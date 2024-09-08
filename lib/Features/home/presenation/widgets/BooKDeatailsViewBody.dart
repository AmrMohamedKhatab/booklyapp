import 'package:booklyapp/Features/home/presenation/widgets/customDeatailsBookAppBar.dart';
import 'package:flutter/material.dart';

class BookDeatilsViewBody extends StatelessWidget {
  const BookDeatilsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            CustomBookDeatailsAppBar(),
          ],
        ));
  }
}

