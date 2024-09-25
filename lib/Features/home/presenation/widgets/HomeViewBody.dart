import 'package:booklyapp/Features/home/presenation/widgets/BestSellerListView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CutomAppBarBookView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/FeaturedListviewBook.dart';
import 'package:booklyapp/Features/home/presenation/widgets/BestSellerListViewItem.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:liquid_pull_refresh/liquid_pull_refresh.dart';

import '../../../../core/utils/styles.dart';

class BookViewBody extends StatefulWidget {
  const BookViewBody({super.key});

  @override
  State<BookViewBody> createState() => _BookViewBodyState();
}

class _BookViewBodyState extends State<BookViewBody> {
  Future onRefresh() async {
    setState(() {});
    return await Future.delayed(const Duration(seconds: 2));
  }

  @override
  Widget build(BuildContext context) {
    return LiquidPullRefresh(
      onRefresh: onRefresh,
      height: 300,
      animSpeedFactor: 1.5,
      backgroundColor: Colors.blue,
      child: const Padding(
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
          ])),
    );
  }
}
