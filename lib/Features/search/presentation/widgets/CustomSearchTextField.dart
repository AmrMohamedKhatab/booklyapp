import 'package:booklyapp/Features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:svg_flutter/svg_flutter.dart';

import '../../../../core/utils/Assets.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key});

  @override

  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (Value) {
          BlocProvider.of<SearchCubit>(context)
            .saveValue = Value;
        BlocProvider.of<SearchCubit>(context)
            .fetchSearchedBooks(catogry: Value);
      },
      cursorColor: Colors.white,
      decoration: InputDecoration(
          hintText: 'Search',
          suffixStyle: const TextStyle(color: Colors.white),
          suffix: SvgPicture.asset(
            Assets.kSearch,
            width: 20,
            height: 20,
          ),
          border: BuildOutlineInputBorder(),
          enabledBorder: BuildOutlineInputBorder(),
          focusedBorder: BuildOutlineInputBorder()),
    );
  }

  OutlineInputBorder BuildOutlineInputBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.white.withOpacity(.70)));
  }
}
