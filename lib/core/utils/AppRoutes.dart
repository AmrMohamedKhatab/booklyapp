import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/Features/page_view/page_view.dart';
import 'package:booklyapp/Features/search/data/repos/search_repo_implementaion.dart';
import 'package:booklyapp/Features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:booklyapp/Features/home/presenation/manager/similar_books_cubit/simalr_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/views/BookViewDeatails.dart';
import 'package:booklyapp/Features/search/presentation/views/search.dart';
import 'package:booklyapp/core/utils/service_locator.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../Features/Splash/presentaion/views/SplashView.dart';
import '../../Features/home/data/repos/home_repo_implementaion.dart';
import '../../Features/home/presenation/views/HomeView.dart';

abstract class AppRoutes {
  static const kHomeView = '/HomeView';
  static const kBookView = '/BookView';
  static const kSearchView = '/SearchView';

  static final routes = GoRouter(routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const Splashview(),
    ),
    GoRoute(
      path: kHomeView,
      builder: (context, state) => const Bookview(),
    ),
    GoRoute(
      path: kBookView,
      builder: (context, state) => BlocProvider(
        create: (context) =>
            SimilrBooksCubit(getIt.get<HomeRepoImplementaion>()),
        child: BookViewsDetails(
          bookModel: state.extra as BookModel,
        ),
      ),
    ),
    GoRoute(
      path: BooksPageView.id,
      builder: (context, state) => const BooksPageView(),
    ),
    GoRoute(
      path: kSearchView,
      builder: (context, state) => BlocProvider(
        create: (context) => SearchCubit(getIt.get<SearchRepoImplementaion>())
          ..fetchSearchedBooks(catogry: 'computer science'),
        child: const SearchView(),
      ),
    ),
  ]);
}
