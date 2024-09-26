import 'package:booklyapp/Features/home/presenation/manager/feature_newset_book_cubit/featured_newset_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/BestSellerListViewItem.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomErrorWidget.dart';
import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BestSellerListView extends StatelessWidget {
  const BestSellerListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FeaturedNewsetCubit, FeaturedNewsetState>(
      builder: (context, state) {
        if (state is FeaturedNewsetSucess) {
          return SliverList.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: BookListViewItem(
                  bookModel: state.books[index],
                ),
              );
            },
          );
        } else if (state is FeaturedNewsetFailure) {
          return SliverToBoxAdapter(
            child: Center(
              child: CustomErrorWidget(
                error_message: state.errorMessage,
              ),
            ),
          );
        } else {
          return SliverToBoxAdapter(
              child: Padding(
                  padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * .3),
                  child: const CircleProgress()));
        }
      },
    );
  }
}
