import 'package:booklyapp/Features/home/data/repos/home_repo_implementaion.dart';
import 'package:booklyapp/Features/home/presenation/manager/feature_newset_book_cubit/featured_newset_cubit.dart';
import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:booklyapp/core/utils/Constants.dart';
import 'package:booklyapp/core/utils/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';

void main() {
  setupServicesLocator();
  runApp(const BlookyApp());
}

class BlookyApp extends StatelessWidget {
  const BlookyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) {
          return FeaturedBooksCubit(
            getIt.get<HomeRepoImplementaion>(),
          )..fetchFeaturedBooks();
        }),
        BlocProvider(create: (context) {
          return FeaturedNewsetCubit(
            getIt.get<HomeRepoImplementaion>(),
          )..fetchNewsetBooks();
        }),
      ],
      child: MaterialApp.router(
          routerConfig: AppRoutes.routes,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
                  scaffoldBackgroundColor: Colors.black,
                  textTheme: textTheme(),
                  iconButtonTheme: IconButtonThemeData(
                      style: ButtonStyle(
                          iconColor: WidgetStateProperty.all(Colors.white))),
                  fontFamily: 'GTSectraFineRegular')
              .copyWith(
            scaffoldBackgroundColor: Colors.black,
          )),
    );
  }

  TextTheme textTheme() => const TextTheme(
        bodyLarge: TextStyle(color: Colors.white),
        bodyMedium: TextStyle(color: Colors.white),
        bodySmall: TextStyle(color: Colors.white),
        displayLarge: TextStyle(color: Colors.white),
        displayMedium: TextStyle(color: Colors.white),
        displaySmall: TextStyle(color: Colors.white),
        headlineLarge: TextStyle(color: Colors.white),
        headlineMedium: TextStyle(color: Colors.white),
        headlineSmall: TextStyle(color: Colors.white),
        labelLarge: TextStyle(color: Colors.white),
        labelMedium: TextStyle(color: Colors.white),
        labelSmall: TextStyle(color: Colors.white),
        titleLarge: TextStyle(color: Colors.white),
        titleMedium: TextStyle(color: Colors.white),
        titleSmall: TextStyle(color: Colors.white),
      );
}
