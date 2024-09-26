import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:booklyapp/core/utils/styles.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Custombutton extends StatefulWidget {
  const Custombutton({
    super.key,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius,
    required this.title,
    this.fontSize,
    this.onPressed,
  });
  final Color backgroundColor;
  final Color textColor;
  final String title;
  final double? fontSize;
  final BorderRadius? borderRadius;
  final void Function()? onPressed;

  @override
  State<Custombutton> createState() => _CustombuttonState();
}

class _CustombuttonState extends State<Custombutton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: TextButton(
        onPressed: widget.onPressed,
        style: TextButton.styleFrom(
          foregroundColor: widget.textColor,
          backgroundColor: widget.backgroundColor,
          shape: RoundedRectangleBorder(
              borderRadius: widget.borderRadius ?? BorderRadius.circular(16)),
        ),
        child: Text(
          widget.title,
          style: Styles.textStyle16.copyWith(
              fontWeight: FontWeight.bold,
              fontFamily: GoogleFonts.montserrat().fontFamily,
              fontSize: widget.fontSize,
              color: widget.textColor),
        ),
      ),
    );
  }
}
