import 'package:booklyapp/Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomErrorWidget.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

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
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: GestureDetector(
                    onTap: () {
                      GoRouter.of(context)
                          .push(AppRoutes.kBookView, extra: state.books[index]);
                    },
                    child: CustomBookImage(
                      width: 2.6,
                      height: 4.4,
                      imagePath:
                          state.books[index].volumeInfo.imageLinks?.thumbnail ??
                              '',
                    ),
                  ),
                );
              }),
        );
      } else if (state is FeaturedBooksFailure) {
        return Center(
            child: CustomErrorWidget(error_message: state.errorMessage));
      } else {
        return const CircleProgress();
      }
    });
  }
}
