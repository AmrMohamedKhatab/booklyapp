import 'package:dio/dio.dart';

abstract class Failure {
  final String errorMessage;
  Failure( this.errorMessage);
}

class ServerFailure extends Failure {
  ServerFailure(super.errorMessage);
  factory ServerFailure.formDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure('Connection timeout with ApiServer');
      case DioExceptionType.sendTimeout:
        return ServerFailure('Send timeout with ApiServer');
      case DioExceptionType.receiveTimeout:
        return ServerFailure('Send receive with ApiServer');
      case DioExceptionType.badCertificate:
        return ServerFailure('Bad certificate with ApiServer');
      case DioExceptionType.badResponse:
        return ServerFailure.fromRespnse(
            dioError.response!.statusCode!, dioError.response!.data);
      case DioExceptionType.cancel:
        return ServerFailure('Cancel with ApiServer');
      case DioExceptionType.connectionError:
        return ServerFailure('Connection error with ApiServer');
      case DioExceptionType.unknown:
        if (dioError.message!.contains('SocketException')) {
          return ServerFailure('No Internet Connection');
        } else {
          return ServerFailure(
              'Unexpected error with ApiServer,Please try again');
        }
      default: 
        return ServerFailure('Opps There was an error ,Please try again later');
    }
  }
  factory ServerFailure.fromRespnse(int statusCode, dynamic response) {
    switch (statusCode) {
      case 400:
        return ServerFailure(response['error']['errors'][0]['message']);
      case 401:
        return ServerFailure(response['error']['errors'][0]['message']);
      case 403:
        return ServerFailure(response['error']['errors'][0]['message']);
      case 404:
        return ServerFailure('Your request not found, Please try again later!');
      case 500:
        return ServerFailure('Internal Sever error ,Please try again later!');
      default:
        return ServerFailure(
            'Opps There was an error ,Please try again later!');
    }
  }
}
