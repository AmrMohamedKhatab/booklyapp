import 'package:booklyapp/Features/home/presenation/widgets/HomeViewBody.dart';
import 'package:flutter/material.dart';

class Homeview extends StatelessWidget {
  static String id = 'HomePage';
  const Homeview({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
       body:  HomeViewBody(),
    );
  }
}
