import 'package:go_router/go_router.dart';

import '../../Features/Splash/presentaion/views/SplashView.dart';
import '../../Features/home/presenation/views/HomePage.dart';

abstract class Approutes {
  static const kHomeView = '/HomeView';
  static final routes = GoRouter(routes: [
  GoRoute(
    path: '/',
    builder: (context, state) => const Splashview(),
  ),
  GoRoute(
    path: kHomeView,
    builder: (context, state) => const Homeview(),
  ),
]);
}
