import 'package:booklyapp/Features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:booklyapp/Features/search/presentation/widgets/CustomSearchTextField.dart';
import 'package:booklyapp/Features/search/presentation/widgets/SearchListView.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_refresh/liquid_pull_refresh.dart';
import '../../../../core/utils/styles.dart';

class SearchViewBody extends StatefulWidget {
  const SearchViewBody({super.key});

  @override
  State<SearchViewBody> createState() => _SearchViewBodyState();
}

class _SearchViewBodyState extends State<SearchViewBody> {
  Future onRefresh() async {
    String SavedValue = BlocProvider.of<SearchCubit>(context).saveValue;
    BlocProvider.of<SearchCubit>(context)
        .fetchSearchedBooks(catogry: '', savedValue: SavedValue);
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
      ),
    );
  }
}
