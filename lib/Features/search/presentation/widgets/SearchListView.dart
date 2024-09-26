import 'package:booklyapp/Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';
import 'package:booklyapp/Features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../home/presenation/widgets/BestSellerListViewItem.dart';
import '../../../home/presenation/widgets/CustomErrorWidget.dart';
import '../../../home/presenation/widgets/circleProgressIndactor.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchBooksState>(
      builder: (context, state) {
        if (state is SearchBooksSucess) {
          return SliverList.builder(
            itemCount: state.books.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: BookListViewItem(
                  bookModel: state.books[index],
                ),
              );
            },
          );
        } else if (state is SearchBooksFailure) {
          return SliverToBoxAdapter(
            child: Center(
              child: CustomErrorWidget(
                error_message: state.errorMessage,
              ),
            ),
          );
        } else {
          return const SliverToBoxAdapter(
              //MediaQuery.of(context).size.height * .3
              child: CircleProgress());
        }
      },
    );
  }
}
