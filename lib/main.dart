import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:booklyapp/core/utils/Constants.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BlookyApp());
}

class BlookyApp extends StatelessWidget {
  const BlookyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
        routerConfig: AppRoutes.routes,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
                brightness: Brightness.dark, fontFamily: 'GTSectraFineRegular')
            .copyWith(
          scaffoldBackgroundColor: Constants.kPrimaryColor,
        ));
  }
}
