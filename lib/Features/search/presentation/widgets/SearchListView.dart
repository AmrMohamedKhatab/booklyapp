import 'package:flutter/material.dart';

import '../../../home/presenation/widgets/BestSellerListViewItem.dart';

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        // return const BookListViewItem();
        return const Text('data');
      },
    );
  }
}
