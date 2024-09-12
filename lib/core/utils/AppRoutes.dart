import 'package:booklyapp/Features/home/presenation/views/BookViewDeatails.dart';
import 'package:booklyapp/Features/search/presentation/views/search.dart';
import 'package:booklyapp/Features/search/presentation/widgets/searchViewBody.dart';
import 'package:go_router/go_router.dart';
import '../../Features/Splash/presentaion/views/SplashView.dart';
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
      builder: (context, state) => const BookViewsDetails(),
    ),
    GoRoute(
      path: kSearchView,
      builder: (context, state) => const SearchView(),
    ),
  ]);
}
