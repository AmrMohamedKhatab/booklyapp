import 'package:flutter/material.dart';

import '../../../../core/utils/Assets.dart';

class FeatureItemListView extends StatelessWidget {
  const FeatureItemListView({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.4 / 4,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: const DecorationImage(
                alignment: Alignment.center,
                image: AssetImage(Assets.test_image),
                fit: BoxFit.fill)),
      ),
    );
  }
}
