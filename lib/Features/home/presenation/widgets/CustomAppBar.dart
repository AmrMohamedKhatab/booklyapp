import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../../core/Assets.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          Assets.logo,
          width: 120,
          height: 120,
        ),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {},
          child: SvgPicture.asset(
            Assets.kSearch,
            width: 30,
            height: 30,
          ),
        ),
      ],
    );
  }
}
