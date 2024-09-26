import 'package:booklyapp/Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/BestSellerListView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CutomAppBarBookView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/FeaturedListviewBook.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_refresh/liquid_pull_refresh.dart';

import '../../../../core/utils/Constants.dart';
import '../../../../core/utils/styles.dart';
import '../manager/feature_newset_book_cubit/featured_newset_cubit.dart';

class BookViewBody extends StatefulWidget {
  const BookViewBody({super.key});

  @override
  State<BookViewBody> createState() => _BookViewBodyState();
}

class _BookViewBodyState extends State<BookViewBody> {
  Future onRefresh() async {
    BlocProvider.of<FeaturedNewsetCubit>(context).fetchNewsetBooks();
    BlocProvider.of<FeaturedBooksCubit>(context).fetchFeaturedBooks();
    Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  Widget build(BuildContext context) {
    return LiquidPullRefresh(
      height: 100,
      borderWidth: 5,
      color: const Color.fromARGB(255, 93, 75, 152),
      backgroundColor: Colors.blue,
      showChildOpacityTransition: false,
      onRefresh: onRefresh,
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
                  'Newset Books',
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
