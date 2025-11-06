import 'package:booklyapp/Features/Splash/presentaion/widgets/SplashViewBody.dart';
import 'package:flutter/material.dart';

class Splashview extends StatelessWidget {
  static String id = 'SplashView';
  const Splashview({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.black,
      body: Splashviewbody(),
    );
  }
}
