import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/Features/home/presenation/manager/similar_books_cubit/simalr_books_cubit.dart';

import 'package:booklyapp/Features/home/presenation/widgets/BooksAction.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/SimilarListView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/bookRating.dart';
import 'package:booklyapp/Features/home/presenation/widgets/customAppBarBookDeatailsBook.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_refresh/liquid_pull_refresh.dart';

import '../../../../core/utils/styles.dart';

class BookDeatilsViewBody extends StatefulWidget {
  final BookModel bookModel;
  const BookDeatilsViewBody({super.key, required this.bookModel});
  @override
  State<BookDeatilsViewBody> createState() => _BookDeatilsViewBodyState();
}

class _BookDeatilsViewBodyState extends State<BookDeatilsViewBody> {
  Future onRefresh() async {
    BlocProvider.of<SimilrBooksCubit>(context)
        .fetchSimilarBooks(catgory: widget.bookModel.volumeInfo.categories![0]);
    Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return LiquidPullRefresh(
      height: 100,
      borderWidth: 5,
      color: const Color.fromARGB(255, 93, 75, 152),
      backgroundColor: Colors.blue,
      showChildOpacityTransition: false,
      onRefresh: onRefresh,
      child: Padding(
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
                      child: Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: CustomBookImage(
                            width: 3,
                            height: 4,
                            imagePath: widget.bookModel.volumeInfo.imageLinks
                                    ?.thumbnail ??
                                '',
                          ))),
                  Text(
                      textAlign: TextAlign.center,
                      widget.bookModel.volumeInfo.title!,
                      style: Styles.textStyle30.copyWith(fontSize: 25)),
                  Text(
                      widget.bookModel.volumeInfo.authors?[0] ??
                          widget.bookModel.volumeInfo.authors?[1] ??
                          widget.bookModel.volumeInfo.authors?[2] ??
                          widget.bookModel.volumeInfo.authors?[3] ??
                          '',
                      textAlign: TextAlign.center,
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
                  BooksAction(
                    bookModel: widget.bookModel,
                  ),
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
      ),
    );
  }
}
