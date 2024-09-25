import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CustomBookImage extends StatelessWidget {
  final String imagePath;
  final double width ;
  final double height ;
  const CustomBookImage({super.key, required this.imagePath, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        //2.6/4.4
          aspectRatio: width/ height,
          child: CachedNetworkImage(
              fit: BoxFit.fill,
              imageUrl: imagePath,
              placeholder: (context, ____) => const CircleProgress(),
              errorWidget: (context, _, __) => const Padding(
                  padding: EdgeInsets.all(8), child: Placeholder()))),
    );
  }
}
