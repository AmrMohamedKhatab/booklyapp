import 'package:booklyapp/core/widgets/CustomButton.dart';
import 'package:flutter/material.dart';

class BooksAction extends StatelessWidget {
  const BooksAction({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          Expanded(
              child: Custombutton(
            backgroundColor: Colors.white,
            textColor: Colors.black,
            title: '19.19\$',
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16), bottomLeft: Radius.circular(16)),
          )),
          Expanded(
              child: Custombutton(
            backgroundColor: Colors.orange,
            textColor: Colors.white,
            fontSize: 16,
            title: 'Free Preview',
            borderRadius: BorderRadius.only(
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16)),
          ))
        ],
      ),
    );
  }
}
