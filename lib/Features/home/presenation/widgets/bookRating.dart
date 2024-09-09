import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/styles.dart';

class BookRating extends StatelessWidget {
  const BookRating(
      {super.key, this.mainAxisAlignment = MainAxisAlignment.start});
  final MainAxisAlignment mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        const Icon(FontAwesomeIcons.solidStar,
            size: 15, color: Color(0xffFFDD4F)),
        const SizedBox(
          width: 6.5,
        ),
        Text('4.8',
            style: Styles.textStyle16.copyWith(
                fontFamily: GoogleFonts.montserrat().fontFamily,
                fontWeight: FontWeight.bold)),
        const SizedBox(
          width: 5,
        ),
        Text('(2390)',
            style: Styles.textStyle14.copyWith(
                fontFamily: GoogleFonts.montserrat().fontFamily,
                color: const Color(0xffffffff).withOpacity(.50),
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}
