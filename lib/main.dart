import 'package:booklyapp/Features/home/data/repos/home_repo.dart';
import 'package:booklyapp/Features/home/data/repos/home_repo_implementaion.dart';
import 'package:booklyapp/Features/home/presenation/manager/feature_newset_book/featured_newset_cubit.dart';
import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:booklyapp/core/utils/Constants.dart';
import 'package:booklyapp/core/utils/service_locator.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';
import 'core/utils/api_services.dart';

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
          return FeaturedBooksCubit(getIt.get<HomeRepoImplementaion>());
        }),
        BlocProvider(create: (context) {
          return FeaturedNewsetCubit(getIt.get<HomeRepoImplementaion>());
        })
      ],
      child: MaterialApp.router(
          routerConfig: AppRoutes.routes,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
                  brightness: Brightness.dark,
                  fontFamily: 'GTSectraFineRegular')
              .copyWith(
            scaffoldBackgroundColor: Constants.kPrimaryColor,
          )),
    );
  }
}
