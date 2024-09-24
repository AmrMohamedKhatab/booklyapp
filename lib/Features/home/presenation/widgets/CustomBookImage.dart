import 'package:flutter/material.dart';

import '../../../../core/utils/Assets.dart';

class CustomBookImage extends StatelessWidget {
  final String imagePath;
  const CustomBookImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.4 / 4,
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
                alignment: Alignment.center,
                image: NetworkImage(imagePath),
                fit: BoxFit.fill)),
      ),
    );
  }
}
