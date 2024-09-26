import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/core/utils/functions/lanuch_url.dart';
import 'package:booklyapp/core/widgets/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class BooksAction extends StatelessWidget {
  final BookModel bookModel;
  const BooksAction({super.key, required this.bookModel});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          const Expanded(
              child: Custombutton(
            backgroundColor: Colors.white,
            textColor: Colors.black,
            title: 'Free',
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
          )),
          Expanded(
              child: Custombutton(
            onPressed: () async {
              launchCutsomUrl(context, bookModel.volumeInfo.previewLink!);
            },
            backgroundColor: Colors.orange,
            textColor: Colors.white,
            fontSize: 16,
            title: getText(bookModel),
            borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16)),
          ))
        ],
      ),
    );
  }

  String getText(BookModel bookmodel) {
    if (bookmodel.volumeInfo.previewLink == null) {
      return 'Not Available';
    } else {
      return 'Preview';
    }
  }
}
