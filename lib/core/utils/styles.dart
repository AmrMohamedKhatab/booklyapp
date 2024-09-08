import 'package:booklyapp/core/utils/Constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract class Styles {
  static const semiBold18 =
      TextStyle(fontSize: 16, fontWeight: FontWeight.w600);
  static const carioTitleMeduim = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
  );
  static const textStyle18 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static const textStyle20 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.normal,
  );
  static const textStyle30 = TextStyle(
    fontSize: 30,
    fontWeight: FontWeight.w900,
    fontFamily: Constants.kGtSectraFine,
    letterSpacing: 1.2,
  );
  static const textStyle14 = TextStyle(
    fontSize: 14,
    color: Colors.grey,
    fontWeight: FontWeight.normal,
  );

  static const textStyle16 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
}
