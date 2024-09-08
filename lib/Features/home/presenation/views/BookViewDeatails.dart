import 'package:flutter/material.dart';
import '../widgets/BooKDeatailsViewBody.dart';

class BookViewsDetails extends StatelessWidget {
  const BookViewsDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(child: BookDeatilsViewBody()),
    );
  }
}
