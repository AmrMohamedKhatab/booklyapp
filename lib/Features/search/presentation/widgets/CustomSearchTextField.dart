import 'package:flutter/material.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../../core/utils/Assets.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.white,
      decoration: InputDecoration(
          hintText: 'Search',
          suffixStyle: const TextStyle(color: Colors.white),
          suffix: SvgPicture.asset(
            Assets.kSearch,
            width: 20,
            height: 20,
          ),
          border: BuildOutlineInputBorder(),
          enabledBorder: BuildOutlineInputBorder(),
          focusedBorder: BuildOutlineInputBorder()),
    );
  }

  OutlineInputBorder BuildOutlineInputBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(.70)));
  }
}
