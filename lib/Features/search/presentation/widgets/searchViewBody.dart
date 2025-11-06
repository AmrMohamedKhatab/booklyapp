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

class _SearchViewBodyState extends State<SearchViewBody>
    with TickerProviderStateMixin {
  late AnimationController _headerAnimationController;
  late AnimationController _searchAnimationController;
  late Animation<double> _headerFadeAnimation;
  late Animation<Offset> _headerSlideAnimation;
  late Animation<double> _searchScaleAnimation;

  bool _isSearchFocused = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _headerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _searchAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _headerFadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _headerAnimationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOutCubic),
    ));

    _headerSlideAnimation = Tween<Offset>(
      begin: const Offset(0.0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _headerAnimationController,
      curve: const Interval(0.2, 0.8, curve: Curves.easeOutBack),
    ));

    _searchScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.02,
    ).animate(CurvedAnimation(
      parent: _searchAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimations() {
    _headerAnimationController.forward();
  }

  @override
  void dispose() {
    _headerAnimationController.dispose();
    _searchAnimationController.dispose();
    super.dispose();
  }

  Future<void> onRefresh() async {
    // Add haptic feedback
    // HapticFeedback.lightImpact();

    final savedValue = BlocProvider.of<SearchCubit>(context).saveValue;
    BlocProvider.of<SearchCubit>(context).fetchSearchedBooks(
      catogry: '',
      savedValue: savedValue,
    );
    await Future.delayed(const Duration(milliseconds: 800));
  }

  void _onSearchFocusChanged(bool hasFocus) {
    setState(() {
      _isSearchFocused = hasFocus;
    });

    if (hasFocus) {
      _searchAnimationController.forward();
    } else {
      _searchAnimationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0F0F23),
            Color(0xFF1A1A2E),
            Color(0xFF16213E),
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
            // Dynamic Header with Search
            SliverAppBar(
              expandedHeight: 200,
              floating: false,
              pinned: true,
              elevation: 0,
              backgroundColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(
                background: _buildAnimatedHeader(size),
              ),
            ),

            // Search TextField Section
            SliverToBoxAdapter(
              child: _buildSearchSection(),
            ),

            // Results Header
            SliverToBoxAdapter(
              child: _buildResultsHeader(),
            ),

            // Search Results
            const SearchResultListView(),

            // Bottom Spacing
            const SliverToBoxAdapter(
              child: SizedBox(height: 100),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedHeader(Size size) {
    return AnimatedBuilder(
      animation: _headerAnimationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _headerFadeAnimation,
          child: SlideTransition(
            position: _headerSlideAnimation,
            child: Container(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Search Icon with Glow Effect
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF00D4AA).withOpacity(0.3),
                          const Color(0xFF00D4AA).withOpacity(0.1),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF00D4AA).withOpacity(0.2),
                        border: Border.all(
                          color: const Color(0xFF00D4AA).withOpacity(0.5),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.search,
                        color: Color(0xFF00D4AA),
                        size: 24,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Title with Modern Typography
                  Text(
                    'Discover Books',
                    style: Styles.textStyle30.copyWith(
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 0.5,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          offset: const Offset(0, 2),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Subtitle
                  Text(
                    'Find your next favorite read',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: Colors.white.withOpacity(0.7),
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: AnimatedBuilder(
        animation: _searchScaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _searchScaleAnimation.value,
            child: Container(
              margin: const EdgeInsets.only(bottom: 24),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: _isSearchFocused
                        ? const Color(0xFF00D4AA).withOpacity(0.3)
                        : Colors.black.withOpacity(0.2),
                    blurRadius: _isSearchFocused ? 20 : 10,
                    offset: const Offset(0, 8),
                    spreadRadius: _isSearchFocused ? 2 : -2,
                  ),
                ],
              ),
              child: CustomTextField(
                onFocusChanged: _onSearchFocusChanged,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildResultsHeader() {
    return BlocBuilder<SearchCubit, SearchBooksState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            children: [
              // Indicator Line
              Container(
                width: 4,
                height: 28,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      const Color(0xFF00D4AA),
                      const Color(0xFF00D4AA).withOpacity(0.5),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              const SizedBox(width: 16),

              // Results Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Search Results',
                      style: Styles.textStyle18.copyWith(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: 0.3,
                      ),
                    ),
                    if (state is SearchBooksSucess) ...[
                      const SizedBox(height: 4),
                      Text(
                        '${state.books.length} books found',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF00D4AA).withOpacity(0.8),
                          letterSpacing: 0.2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Filter/Sort Button (Optional)
              if (state is SearchBooksSucess && state.books.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.tune,
                        color: Color(0xFF00D4AA),
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Filter',
                        style: TextStyle(
                          color: Color(0xFF00D4AA),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
