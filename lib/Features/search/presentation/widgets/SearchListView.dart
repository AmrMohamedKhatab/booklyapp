import 'package:booklyapp/Features/home/presenation/manager/feature_book_cubit/featured_books_cubit.dart';
import 'package:booklyapp/Features/search/presentation/manager/search_cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/presenation/widgets/BestSellerListViewItem.dart';
import '../../../home/presenation/widgets/CustomErrorWidget.dart';
import '../../../home/presenation/widgets/circleProgressIndactor.dart';

class SearchResultListView extends StatefulWidget {
  const SearchResultListView({super.key});

  @override
  State<SearchResultListView> createState() => _SearchResultListViewState();
}

class _SearchResultListViewState extends State<SearchResultListView>
    with TickerProviderStateMixin {
  late AnimationController _staggerController;
  final List<AnimationController> _itemControllers = [];
  final List<Animation<double>> _slideAnimations = [];
  final List<Animation<double>> _fadeAnimations = [];

  @override
  void initState() {
    super.initState();
    _staggerController = AnimationController(
      duration: const Duration(milliseconds: 2000),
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

  void _initializeItemAnimations(int itemCount) {
    // Clear existing controllers
    for (final controller in _itemControllers) {
      controller.dispose();
    }
    _itemControllers.clear();
    _slideAnimations.clear();
    _fadeAnimations.clear();

    // Create new controllers and animations
    for (int i = 0; i < itemCount; i++) {
      final controller = AnimationController(
        duration: const Duration(milliseconds: 800),
        vsync: this,
      );
      _itemControllers.add(controller);

      final slideAnimation = Tween<double>(
        begin: 50.0,
        end: 0.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.easeOutCubic,
      ));
      _slideAnimations.add(slideAnimation);

      final fadeAnimation = Tween<double>(
        begin: 0.0,
        end: 1.0,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ));
      _fadeAnimations.add(fadeAnimation);

      // Stagger the animations
      Future.delayed(Duration(milliseconds: i * 100), () {
        if (mounted) controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchBooksState>(
      builder: (context, state) {
        if (state is SearchBooksSucess) {
          // Initialize animations when books are loaded
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_itemControllers.length != state.books.length) {
              _initializeItemAnimations(state.books.length);
            }
          });

          if (state.books.isEmpty) {
            return _buildEmptyState();
          }

          return SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverList.builder(
              itemCount: state.books.length,
              itemBuilder: (context, index) {
                return AnimatedBuilder(
                  animation: _itemControllers.length > index
                      ? _itemControllers[index]
                      : AnimationController(vsync: this),
                  builder: (context, child) {
                    final slideValue = _slideAnimations.length > index
                        ? _slideAnimations[index].value
                        : 0.0;
                    final fadeValue = _fadeAnimations.length > index
                        ? _fadeAnimations[index].value
                        : 1.0;

                    return Transform.translate(
                      offset: Offset(0, slideValue),
                      child: Opacity(
                        opacity: fadeValue,
                        child: _buildModernBookItem(
                          state.books[index],
                          index,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          );
        } else if (state is SearchBooksFailure) {
          return _buildErrorState(state.errorMessage);
        } else {
          return _buildLoadingState();
        }
      },
    );
  }

  Widget _buildModernBookItem(dynamic bookModel, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.04),
          ],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00D4AA).withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: -5,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            _animateItemTap(index);
            // Navigate to book details
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: BookListViewItem(
              bookModel: bookModel,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return SliverToBoxAdapter(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.4,
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Empty state illustration
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    const Color(0xFF00D4AA).withOpacity(0.2),
                    const Color(0xFF00D4AA).withOpacity(0.05),
                    Colors.transparent,
                  ],
                ),
              ),
              child: Container(
                margin: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.search_off,
                  color: Colors.white.withOpacity(0.6),
                  size: 40,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Empty state text
            Text(
              'No books found',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.8),
                letterSpacing: 0.3,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Try searching with different keywords or check your spelling',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: Colors.white.withOpacity(0.6),
                height: 1.4,
              ),
            ),

            const SizedBox(height: 32),

            // Suggestions
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'Search Tips:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF00D4AA),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...[
                    'Try book titles',
                    'Search by author name',
                    'Use genre keywords'
                  ].map(
                    (tip) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: const Color(0xFF00D4AA).withOpacity(0.6),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            tip,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(String errorMessage) {
    return SliverToBoxAdapter(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.3,
        margin: const EdgeInsets.symmetric(horizontal: 24),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.red.withOpacity(0.1),
              Colors.red.withOpacity(0.05),
            ],
          ),
          border: Border.all(
            color: Colors.red.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.red.withOpacity(0.1),
                border: Border.all(
                  color: Colors.red.withOpacity(0.3),
                  width: 2,
                ),
              ),
              child: Icon(
                Icons.error_outline,
                color: Colors.red.withOpacity(0.8),
                size: 40,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Search Error',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.red.withOpacity(0.9),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              errorMessage,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.red.withOpacity(0.7),
                height: 1.4,
              ),
            ),

            const SizedBox(height: 24),

            // Retry button
            ElevatedButton.icon(
              onPressed: () {
                // Trigger retry
                final cubit = BlocProvider.of<SearchCubit>(context);
                final savedValue = cubit.saveValue;
                cubit.fetchSearchedBooks(catogry: '', savedValue: savedValue);
              },
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Try Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.withOpacity(0.2),
                foregroundColor: Colors.red.withOpacity(0.9),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.red.withOpacity(0.3),
                    width: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return SliverToBoxAdapter(
      child: Container(
        height: MediaQuery.of(context).size.height * 0.4,
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Modern loading indicator
            Stack(
              alignment: Alignment.center,
              children: [
                // Outer rotating ring
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      const Color(0xFF00D4AA).withOpacity(0.3),
                    ),
                  ),
                ),
                // Middle ring
                SizedBox(
                  width: 60,
                  height: 60,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      const Color(0xFF00D4AA).withOpacity(0.6),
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
                // Center pulse
                Container(
                  width: 12,
                  height: 12,
                  decoration: const BoxDecoration(
                    color: Color(0xFF00D4AA),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Loading text
            Text(
              'Searching for books...',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.white.withOpacity(0.8),
                letterSpacing: 0.3,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Please wait while we find the best matches',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.6),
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
