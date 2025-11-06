import 'package:booklyapp/Features/home/presenation/manager/similar_books_cubit/simalr_books_cubit.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomBookImage.dart';
import 'package:booklyapp/Features/home/presenation/widgets/CustomErrorWidget.dart';
import 'package:booklyapp/Features/home/presenation/widgets/circleProgressIndactor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/AppRoutes.dart';

class SimilarBooksListViewItem extends StatefulWidget {
  const SimilarBooksListViewItem({super.key});

  @override
  State<SimilarBooksListViewItem> createState() =>
      _SimilarBooksListViewItemState();
}

class _SimilarBooksListViewItemState extends State<SimilarBooksListViewItem>
    with TickerProviderStateMixin {
  late AnimationController _staggerController;
  final List<AnimationController> _itemControllers = [];
  final List<Animation<double>> _scaleAnimations = [];
  final List<Animation<double>> _fadeAnimations = [];

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _staggerController.dispose();
    for (final controller in _itemControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _initializeAnimations(int itemCount) {
    // Clear existing controllers
    for (final controller in _itemControllers) {
      controller.dispose();
    }
    _itemControllers.clear();
    _scaleAnimations.clear();
    _fadeAnimations.clear();

    // Create new controllers and animations
    for (int i = 0; i < itemCount; i++) {
      final controller = AnimationController(
        duration: const Duration(milliseconds: 800),
        vsync: this,
      );
      _itemControllers.add(controller);

      final scaleAnimation = Tween<double>(
        begin: 0.8,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.elasticOut,
      ));
      _scaleAnimations.add(scaleAnimation);

      final fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
      ));
      _fadeAnimations.add(fadeAnimation);

      // Stagger the animations
      Future.delayed(Duration(milliseconds: i * 150), () {
        if (mounted) controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilrBooksCubit, SimalrBooksState>(
      builder: (context, state) {
        if (state is SimilrBooksSucess) {
          // Initialize animations when books are loaded
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_itemControllers.length != state.books.length) {
              _initializeAnimations(state.books.length);
            }
          });

          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.22,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                return AnimatedBuilder(
                  animation: _itemControllers.length > index
                      ? _itemControllers[index]
                      : AnimationController(vsync: this),
                  builder: (context, child) {
                    final scaleValue = _scaleAnimations.length > index
                        ? _scaleAnimations[index].value
                        : 1.0;
                    final fadeValue = _fadeAnimations.length > index
                        ? _fadeAnimations[index].value
                        : 1.0;

                    return Transform.scale(
                      scale: scaleValue,
                      child: Opacity(
                        opacity: fadeValue,
                        child:
                            _buildBookItem(context, state.books[index], index),
                      ),
                    );
                  },
                );
              },
            ),
          );
        } else if (state is SimilrBooksFaiulre) {
          return _buildErrorWidget(state.errorMessage);
        } else {
          return _buildLoadingWidget();
        }
      },
    );
  }

  Widget _buildBookItem(BuildContext context, dynamic book, int index) {
    return Container(
      margin: const EdgeInsets.only(right: 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            _animateItemTap(index);
            Future.delayed(const Duration(milliseconds: 200), () {
              GoRouter.of(context).pushReplacement(
                AppRoutes.kBookView,
                extra: book,
              );
            });
          },
          child: Container(
            width: MediaQuery.of(context).size.width * 0.28,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ],
              ),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00D4AA).withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                  spreadRadius: -3,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Book Image
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: CustomBookImage(
                      width: 2,
                      height: 4,
                      imagePath: book.volumeInfo.imageLinks?.thumbnail ?? '',
                    ),
                  ),
                ),

                // Gradient Overlay
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),
                ),

                // Book Info
                Positioned(
                  bottom: 12,
                  left: 8,
                  right: 8,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        book.volumeInfo.title ?? 'Unknown',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        book.volumeInfo.authors?.first ?? 'Unknown Author',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: const Color(0xFF00D4AA).withOpacity(0.9),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                // Shimmer Effect on Hover
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _itemControllers.length > index
                        ? _itemControllers[index]
                        : AnimationController(vsync: this),
                    builder: (context, child) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Colors.white.withOpacity(0.1),
                              Colors.transparent,
                              Colors.white.withOpacity(0.1),
                            ],
                            stops: const [0.0, 0.5, 1.0],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorWidget(String errorMessage) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.22,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.red.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: Colors.red.withOpacity(0.7),
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              'Failed to load similar books',
              style: TextStyle(
                color: Colors.red.withOpacity(0.8),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.22,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Outer ring
            SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(
                  const Color(0xFF00D4AA).withOpacity(0.3),
                ),
              ),
            ),
            // Inner ring
            const SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xFF00D4AA),
                ),
              ),
            ),
            // Center dot
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF00D4AA),
                shape: BoxShape.circle,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _animateItemTap(int index) {
    if (_itemControllers.length > index) {
      _itemControllers[index].reverse().then((_) {
        if (mounted) {
          _itemControllers[index].forward();
        }
      });
    }
  }
}
