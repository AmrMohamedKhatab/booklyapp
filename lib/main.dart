import 'package:booklyapp/Features/Splash/presentaion/views/SplashView.dart';
import 'package:booklyapp/core/utils/Constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'Features/home/presenation/views/HomePage.dart';

void main() {
  runApp(const BlookyApp());
}

class BlookyApp extends StatelessWidget {
  const BlookyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        routes: {
          Homeview.id: (context) => const Homeview(),
          Splashview.id: (context) => const Splashview(),
        },
        initialRoute: Splashview.id,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
                brightness: Brightness.dark, fontFamily: 'GTSectraFineRegular')
            .copyWith(
          scaffoldBackgroundColor: Constants.kPrimaryColor,
        ));
  }
}
