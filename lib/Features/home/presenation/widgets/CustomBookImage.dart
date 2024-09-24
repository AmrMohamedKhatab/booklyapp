import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:redacted/redacted.dart';

import '../../../../core/utils/Assets.dart';

class CustomBookImage extends StatelessWidget {
  final String imagePath;
  const CustomBookImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
          aspectRatio: 2.4 / 4,
          child: CachedNetworkImage(
              fit: BoxFit.fill,
              imageUrl: imagePath,
              placeholder: (context, ____) => const CircleProgress(),
              // AspectRatio(
              //       aspectRatio: 2.4 / 4,
              //       child: Container(
              //         width: 200,
              //       ).redacted(
              //           context: context,
              //           redact: true,
              //       )),
              errorWidget: (context, _, __) => const Padding(
                  padding: EdgeInsets.all(8), child: Placeholder()))),
    );
  }
}
