import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../../core/utils/Assets.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 60, bottom: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            Assets.logo,
            height: 18,
          ),
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              GoRouter.of(context).pushReplacement(AppRoutes.kSearchView);
            },
            child: SvgPicture.asset(
              Assets.kSearch,
              width: 30,
              height: 30,
            ),
          ),
        ],
      ),
    );
  }
}
