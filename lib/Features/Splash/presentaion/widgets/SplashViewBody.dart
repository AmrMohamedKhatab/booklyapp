import 'package:booklyapp/Features/Splash/presentaion/widgets/CustomSlidigingAnimation..dart';
import 'package:booklyapp/Features/home/presenation/views/HomeView.dart';
import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/Constants.dart';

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
    InitSlidingAnimation();
    NavigateToHome();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomSlidingAnimation(
            isImage: true, slidingAnimtaion: slidingAnimtaionLogo),
        const SizedBox(
          height: 4,
        ),
        CustomSlidingAnimation(
            isImage: false, slidingAnimtaion: slidingAnimtaion),
      ],
    );
  }

  void NavigateToHome() {
    Future.delayed(const Duration(seconds: 3), () {
      // Get.to(() {
      //   return const Homeview();
      // },
      //     transition: Transition.rightToLeft,
      //     duration: Constants.KTransitionDuration);
      GoRouter.of(context).pushReplacement(AppRoutes.kHomeView);
    });
  }

  void InitSlidingAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    slidingAnimtaionLogo =
        Tween<double>(begin: 0, end: 5).animate(animationController);
    slidingAnimtaion =
        Tween<double>(begin: 0, end: 2).animate(animationController);
    animationController.forward();
  }
}
