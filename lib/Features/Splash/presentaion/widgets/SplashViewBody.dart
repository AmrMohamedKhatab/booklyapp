import 'package:flutter/material.dart';
import '../../../../core/Assets.dart';

class Splashviewbody extends StatefulWidget {
  const Splashviewbody({super.key});

  @override
  State<Splashviewbody> createState() => _SplashviewbodyState();
}

class _SplashviewbodyState extends State<Splashviewbody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> slidingAnimtaion;
  late Animation<double> slidingAnimtaionLogo;

  //animation controller 0 1Evaluation<double
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    slidingAnimtaionLogo =
        Tween<double>(begin: 0, end: 5).animate(animationController);
    slidingAnimtaion =
        Tween<double>(begin: 0, end: 2).animate(animationController);
    animationController.forward();
    animationController.addListener(() {
      setState(() {});
    });
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FadeTransition(
            opacity: slidingAnimtaionLogo, child: Image.asset(Assets.logo)),
        const SizedBox(
          height: 4,
        ),
        FadeTransition(
          opacity: slidingAnimtaion,
          child: const Text(
            'Read Free Books',
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
