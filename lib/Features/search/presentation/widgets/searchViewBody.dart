import 'package:booklyapp/Features/search/presentation/widgets/CustomSearchTextField.dart';
import 'package:booklyapp/Features/search/presentation/widgets/SearchListView.dart';
import 'package:flutter/material.dart';

import '../../../../core/utils/styles.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
              child: SizedBox(
            height: 20,
          )),
          SliverToBoxAdapter(child: CustomTextField()),
          SliverToBoxAdapter(
              child: SizedBox(
            height: 16,
          )),
          SliverToBoxAdapter(
            child: Text(
              'Search Result',
              style: Styles.textStyle18,
            ),
          ),
          SliverToBoxAdapter(
              child: SizedBox(
            height: 16,
          )),
          SearchResultListView()
        ],
      ),
    );
  }
}
