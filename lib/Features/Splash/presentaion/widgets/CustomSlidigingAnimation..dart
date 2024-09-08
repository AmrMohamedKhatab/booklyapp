import 'package:flutter/material.dart';

import '../../../../core/utils/Assets.dart';

class CustomSlidingAnimation extends StatelessWidget {
  final bool isImage;
  const CustomSlidingAnimation({
    super.key,
    required this.slidingAnimtaion,
    required this.isImage,
  });

  final Animation<double> slidingAnimtaion;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: slidingAnimtaion,
      builder: (context, child) {
        return FadeTransition(
            opacity: slidingAnimtaion,
            child: (isImage)
                ? Image.asset(Assets.logo)
                : const Text(
                    'Read Free Books',
                    textAlign: TextAlign.center,
                  ));
      },
    );
  }
}
