import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/bookRating.dart';
import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/styles.dart';

class BookListViewItem extends StatelessWidget {
  final BookModel bookModel;
  const BookListViewItem({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        GoRouter.of(context).push(
          AppRoutes.kBookView,
          extra: bookModel,
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 200,
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CustomBookImage(
              width: 2.1,
              height: 3.1,
              imagePath: bookModel.volumeInfo.imageLinks?.thumbnail ?? ''),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  child: Text(
                    bookModel.volumeInfo.title!,
                    style: Styles.textStyle20.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                ),
                const SizedBox(
                  height: 3,
                ),
                Text(
                    bookModel.volumeInfo.authors?[0] ??
                        bookModel.volumeInfo.authors?[1] ??
                        bookModel.volumeInfo.authors?[2] ??
                        bookModel.volumeInfo.authors?[3] ??
                        '',
                    style: Styles.textStyle14),
                const SizedBox(
                  height: 3,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Free',
                        style: Styles.textStyle20.copyWith(
                            fontWeight: FontWeight.bold,
                            fontFamily: GoogleFonts.montserrat().fontFamily)),
                    const BookRating()
                  ],
                ),
              ],
            ),
          )
        ]),
      ),
    );
  }
}
