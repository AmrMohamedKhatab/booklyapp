import 'package:booklyapp/Features/home/data/repos/home_repo_implementaion.dart';
import 'package:booklyapp/Features/search/data/repos/search_repo_implementaion.dart';
import 'package:booklyapp/core/utils/api_services.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;
void setupServicesLocator() {
  getIt.registerSingleton<ApiService>(ApiService(Dio()));
  getIt.registerSingleton<HomeRepoImplementaion>(
    HomeRepoImplementaion(
      getIt.get<ApiService>(),
    ),
  );
  getIt.registerSingleton<SearchRepoImplementaion>(
    SearchRepoImplementaion(
      getIt.get<ApiService>(),
    ),
  );
}
