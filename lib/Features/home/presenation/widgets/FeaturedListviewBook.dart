import 'package:booklyapp/Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomErrorWidget.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomListViewItem.dart';
import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:redacted/redacted.dart';

class FeaturedBooksListView extends StatelessWidget {
  const FeaturedBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedBooksCubit, FeaturedBooksState>(
        builder: (context, state) {
      if (state is FeaturedBooksSucess) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.338,
          child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, index) {
                return const FeatureItemListView();
              }),
        );
      } else if (state is FeaturedBooksFailure) {
        return CustomErrorWidget(error_message: state.errorMessage);
      } else {
        return const CircleProgress();
        // return SizedBox(
        //   height: MediaQuery.of(context).size.height * 0.338,
        //   child: ListView.builder(
        //       physics: const BouncingScrollPhysics(),
        //       scrollDirection: Axis.horizontal,
        //       itemCount: 5,
        //       itemBuilder: (context, index) {
        //         return const FeatureItemListView().redacted(
        //           context: context,
        //           redact: false,
        //         );
        //       }),
        // );
      }
    });
  }
}
