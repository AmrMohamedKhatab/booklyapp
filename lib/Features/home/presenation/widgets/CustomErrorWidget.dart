import 'package:flutter/material.dart';
import '../../../../core/utils/styles.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({super.key, required this.error_message});
  final String error_message;

  @override
  Widget build(BuildContext context) {
    return Text(
      error_message,
      style: Styles.textStyle18,
    );
  }
}
