import 'package:booklyapp/Features/home/presenation/manager/similar_books_cubit/simalr_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomErrorWidget.dart';
import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/AppRoutes.dart';

class SimilarBooksListViewItem extends StatelessWidget {
  const SimilarBooksListViewItem({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilrBooksCubit, SimalrBooksState>(
      builder: (context, state) {
        if (state is SimilrBooksSucess) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.18,
            child: ListView.builder(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.horizontal,
                itemCount: state.books.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: InkWell(
                      onTap: () {
                        GoRouter.of(context).pushReplacement(
                            AppRoutes.kBookView,
                            extra: state.books[index]);
                      },
                      child: CustomBookImage(
                        width: 2,
                        height: 4,
                        imagePath: state.books[index].volumeInfo.imageLinks
                                ?.thumbnail ??
                            '',
                      ),
                    ),
                  );
                }),
          );
        } else if (state is SimilrBooksFaiulre) {
          return CustomErrorWidget(error_message: state.errorMessage);
        } else {
          return Padding(
              padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * .07),
              child: const CircleProgress());
        }
      },
    );
  }
}
