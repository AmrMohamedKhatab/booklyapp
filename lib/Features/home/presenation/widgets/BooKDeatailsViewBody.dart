import 'package:booklyapp/Features/home/presenation/widgets/BooksAction.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/SimilarListView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/bookRating.dart';
import 'package:booklyapp/Features/home/presenation/widgets/customAppBarBookDeatailsBook.dart';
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
      child: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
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
                        child: CustomBookImage(
                          width: 3,
                          height: 4,
                          imagePath:
                              'https://th.bing.com/th/id/OIP.tC5uItpH-BLvuKnHs5gC4AHaHa?w=161&h=180&c=7&r=0&o=5&dpr=1.1&pid=1.7',
                        ))),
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
                const SizedBox(
                  height: 50,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('You can also like',
                      style: Styles.textStyle14.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                ),
                const SizedBox(height: 16),
                const SimilarBooksListViewItem(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
