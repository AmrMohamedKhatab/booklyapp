import 'package:booklyapp/Features/home/presenation/views/BookViewDeatails.dart';
import 'package:go_router/go_router.dart';
import '../../Features/Splash/presentaion/views/SplashView.dart';
import '../../Features/home/presenation/views/BookView.dart';

abstract class Approutes {
  static const kHomeView = '/HomeView';
  static const kBookView = '/BookView';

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
  ]);
}
