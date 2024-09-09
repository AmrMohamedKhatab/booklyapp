import 'package:booklyapp/Features/home/presenation/widgets/BooksAction.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomListViewItem.dart';
import 'package:booklyapp/Features/home/presenation/widgets/bookRating.dart';
import 'package:booklyapp/Features/home/presenation/widgets/customDeatailsBookAppBar.dart';
import 'package:booklyapp/core/widgets/CustomButton.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/styles.dart';

class BookDeatilsViewBody extends StatelessWidget {
  const BookDeatilsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          children: [
            const CustomBookDeatailsAppBar(),
            const SizedBox(
              height: 30,
            ),
            Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.2),
                child: const Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: FeatureItemListView())),
            const Text('The Jungle Book', style: Styles.textStyle30),
            Text('Rudyrad Kipling ',
                style: Styles.textStyle18.copyWith(
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.italic,
                    color: Colors.white.withOpacity(.7))),
            const SizedBox(
              height: 18,
            ),
            const BookRating(
              mainAxisAlignment: MainAxisAlignment.center,
            ),
            const SizedBox(
              height: 37,
            ),
            const BooksAction(),
          ],
        ));
  }
}
