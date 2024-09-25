import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/similar_books_cubit/simalr_books_cubit.dart';
import '../widgets/BooKDeatailsViewBody.dart';

class BookViewsDetails extends StatefulWidget {
  final BookModel bookModel;
  const BookViewsDetails({super.key, required this.bookModel});

  @override
  State<BookViewsDetails> createState() => _BookViewsDetailsState();
}

class _BookViewsDetailsState extends State<BookViewsDetails> {
  @override
  void initState() {
    BlocProvider.of<SimilrBooksCubit>(context).fetchSimilarBooks(
        catgory: widget.bookModel.volumeInfo.categories?[0] ??
            widget.bookModel.volumeInfo.categories?[1] ??
            widget.bookModel.volumeInfo.categories?[2] ??
            widget.bookModel.volumeInfo.categories?[3] ??
            widget.bookModel.volumeInfo.categories?[4] ??
            'computer');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: BookDeatilsViewBody(
        bookModel: widget.bookModel,
      )),
    );
  }
}
