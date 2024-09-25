import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:flutter/material.dart';

class SimilarBooksListViewItem extends StatelessWidget {
  const SimilarBooksListViewItem({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.18,
      child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          scrollDirection: Axis.horizontal,
          itemCount: 10,
          itemBuilder: (context, index) {
            return const CustomBookImage(
              width: 2,
              height: 4,
              imagePath: 'https://th.bing.com/th/id/OIP.tC5uItpH-BLvuKnHs5gC4AHaHa?w=161&h=180&c=7&r=0&o=5&dpr=1.1&pid=1.7',);
          }),
    );
  }
}
