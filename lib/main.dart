import 'package:booklyapp/Features/Splash/presentaion/SplashView.dart';
import 'package:booklyapp/core/Constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(const BlookyApp());
}

class BlookyApp extends StatelessWidget {
  const BlookyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        home: const Splashview(),
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Constants.kPrimaryColor,
        ));
  }
}
