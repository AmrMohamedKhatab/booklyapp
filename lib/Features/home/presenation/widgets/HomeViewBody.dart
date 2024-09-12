import 'package:booklyapp/Features/home/presenation/widgets/CutomAppBarBookView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/FeaturedListviewBook.dart';
import 'package:booklyapp/Features/home/presenation/widgets/BestSellerListViewItem.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/utils/styles.dart';

class BookViewBody extends StatelessWidget {
  const BookViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 30),
        child: CustomScrollView(slivers: [
          SliverToBoxAdapter(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(),
              FeaturedBooksListView(),
              SizedBox(
                height: 30,
              ),
              Text(
                'Best Seller',
                style: Styles.semiBold18,
              ),
              SizedBox(
                height: 20,
              ),
            ],
          )),
          BestSellerListView(),
        ]));
  }
}

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return const BookListViewItem();
      },
    );
  }
}
