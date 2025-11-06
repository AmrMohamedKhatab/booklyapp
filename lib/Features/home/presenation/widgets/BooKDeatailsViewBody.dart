import 'package:booklyapp/Features/home/data/models/book_model/book_model.dart';
import 'package:booklyapp/Features/home/presenation/manager/similar_books_cubit/simalr_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/BooksAction.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/SimilarListView.dart';
import 'package:booklyapp/Features/home/presenation/widgets/bookRating.dart';
import 'package:booklyapp/Features/home/presenation/widgets/customAppBarBookDeatailsBook.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:liquid_pull_refresh/liquid_pull_refresh.dart';

import '../../../../core/utils/styles.dart';

class BookDeatilsViewBody extends StatefulWidget {
  final BookModel bookModel;
  const BookDeatilsViewBody({super.key, required this.bookModel});

  @override
  State<BookDeatilsViewBody> createState() => _BookDeatilsViewBodyState();
}

class _BookDeatilsViewBodyState extends State<BookDeatilsViewBody>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.7, curve: Curves.easeOutCubic),
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 1.0, curve: Curves.easeOutCubic),
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> onRefresh() async {
    final cubit = BlocProvider.of<SimilrBooksCubit>(context);
    cubit.fetchSimilarBooks(
      catgory: widget.bookModel.volumeInfo.categories?.first ?? '',
    );
    await Future.delayed(const Duration(milliseconds: 800));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF1A1A2E),
            Color(0xFF16213E),
            Color(0xFF0F3460),
          ],
        ),
      ),
      child: LiquidPullRefresh(
        height: 120,
        borderWidth: 3,
        color: const Color(0xFF00D4AA),
        backgroundColor: const Color(0xFF16213E),
        showChildOpacityTransition: true,
        onRefresh: onRefresh,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              sliver: SliverFillRemaining(
                hasScrollBody: false,
                child: AnimatedBuilder(
                  animation: _animationController,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const CustomBookDeatailsAppBar(),
                            const SizedBox(height: 40),

                            // Hero Book Image with Glassmorphism Effect
                            _buildHeroBookImage(size),
                            const SizedBox(height: 32),

                            // Book Title with Modern Typography
                            _buildBookTitle(),
                            const SizedBox(height: 12),

                            // Author with Subtle Animation
                            _buildAuthorInfo(),
                            const SizedBox(height: 24),

                            // Rating with Custom Design
                            _buildRatingSection(),
                            const SizedBox(height: 40),

                            // Action Buttons with Modern Style
                            BooksAction(bookModel: widget.bookModel),
                            const SizedBox(height: 60),

                            // Similar Books Section with Enhanced Header
                            _buildSimilarBooksSection(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroBookImage(Size size) {
    return Hero(
      tag: 'book_${widget.bookModel.id}',
      child: Container(
        width: size.width * 0.45,
        height: size.width * 0.6,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00D4AA).withOpacity(0.3),
              blurRadius: 25,
              offset: const Offset(0, 15),
              spreadRadius: -5,
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              CustomBookImage(
                width: 3,
                height: 4,
                imagePath:
                    widget.bookModel.volumeInfo.imageLinks?.thumbnail ?? '',
              ),
              // Glassmorphism overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.1),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBookTitle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        widget.bookModel.volumeInfo.title ?? 'Unknown Title',
        textAlign: TextAlign.center,
        style: Styles.textStyle30.copyWith(
          fontSize: 26,
          fontWeight: FontWeight.w700,
          height: 1.2,
          color: Colors.white,
          shadows: [
            Shadow(
              color: Colors.black.withOpacity(0.3),
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthorInfo() {
    final authors = widget.bookModel.volumeInfo.authors;
    final authorText =
        authors?.isNotEmpty == true ? authors!.first : 'Unknown Author';

    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 800),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Text(
                authorText,
                textAlign: TextAlign.center,
                style: Styles.textStyle18.copyWith(
                  fontWeight: FontWeight.w500,
                  fontStyle: FontStyle.italic,
                  color: const Color(0xFF00D4AA),
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildRatingSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: const BookRating(
        mainAxisAlignment: MainAxisAlignment.center,
      ),
    );
  }

  Widget _buildSimilarBooksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8, bottom: 20),
          child: Row(
            children: [
              Container(
                width: 4,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF00D4AA),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'You might also like',
                style: Styles.textStyle14.copyWith(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
        const SimilarBooksListViewItem(),
        const SizedBox(height: 40),
      ],
    );
  }
}
