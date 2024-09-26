import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/Features/search/data/repos/search_repo.dart';
import 'package:booklyapp/core/errors/failure.dart';
import 'package:booklyapp/core/utils/api_services.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepoImplementaion implements SearchRepo {
  final ApiService dioService;
  SearchRepoImplementaion(this.dioService);
  @override
  Future<Either<Failure, List<BookModel>>> searchBooks(
      {required String catgory}) async {
    try {
      var data = await dioService.get(
          endPoint:
              'volumes?Filtering=free-ebooks&q=$catgory&Sorting=relevance');
      List<BookModel> books = [];
      for (int i = 0; i < data['items'].length; i++) {
        try {
          books.add(BookModel.fromJson(data['items'][i]));
        } catch (e) {
          books.add(BookModel.fromJson(data['items'][i]));
        }
      }
      return right(books);
    } catch (e) {
      if (e is DioException) {
        return left(ServerFailure.formDioError(e));
      }
      return left(ServerFailure(e.toString()));
    }
  }
}
