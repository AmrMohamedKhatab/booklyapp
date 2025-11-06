import 'package:booklyapp/core/utils/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BooksPageView extends StatefulWidget {
  static const String id = '/pageView';

  const BooksPageView({super.key});
  @override
  _BooksPageViewState createState() => _BooksPageViewState();
}

class _BooksPageViewState extends State<BooksPageView> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int currentPage = 0;

  final List<BookData> books = [
    BookData(
      title: 'Black Suits You',
      author: 'Ahlam Mosteghanemi',
      rating: 4.8,
      color: const Color(0xFF6A5ACD),
      pages: 320,
      category: 'Novel',
    ),
    BookData(
      title: 'One Hundred Years of Solitude',
      author: 'Gabriel García Márquez',
      rating: 4.9,
      color: const Color(0xFF9C27B0),
      pages: 448,
      category: 'Literature',
    ),
    BookData(
      title: 'Kalila and Dimna',
      author: 'Ibn al-Muqaffa',
      rating: 4.7,
      color: const Color(0xFF3F51B5),
      pages: 280,
      category: 'Heritage',
    ),
    BookData(
      title: 'The Future of the Mind',
      author: 'Michio Kaku',
      rating: 4.6,
      color: const Color(0xFF00BCD4),
      pages: 395,
      category: 'Science',
    ),
    BookData(
      title: 'The Subtle Art of Not Giving',
      author: 'Mark Manson',
      rating: 4.5,
      color: Colors.red,
      pages: 224,
      category: 'Self-Development',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Bookly',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentPage = index;
                });
              },
              itemCount: books.length,
              itemBuilder: (context, index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateY((currentPage - index) * 0.3),
                  child: _buildBookCard(books[index], index == currentPage),
                );
              },
            ),
          ),
          const SizedBox(height: 30),
          _buildPageIndicator(),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  Widget _buildBookCard(BookData book, bool isActive) {
    return GestureDetector(
      onTap: () {
        _showBookDetails(book);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: EdgeInsets.symmetric(vertical: isActive ? 0 : 40),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              book.color.withOpacity(0.8),
              book.color,
              book.color.withOpacity(0.9),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: book.color.withOpacity(0.4),
              blurRadius: isActive ? 25 : 15,
              offset: Offset(0, isActive ? 15 : 10),
              spreadRadius: isActive ? 2 : 0,
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white.withOpacity(0.1),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.book,
                        size: 80,
                        color: Colors.white.withOpacity(0.9),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.white.withOpacity(0.2),
                        ),
                        child: Text(
                          book.category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      book.author,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.star,
                                color: Colors.amber, size: 20),
                            const SizedBox(width: 5),
                            Text(
                              book.rating.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.book_outlined,
                                color: Colors.white.withOpacity(0.7), size: 18),
                            const SizedBox(width: 5),
                            Text(
                              '${book.pages} pages',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        books.length,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: currentPage == index
                ? books[currentPage].color
                : Colors.white.withOpacity(0.3),
          ),
        ),
      ),
    );
  }

  void _showBookDetails(BookData book) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              book.color.withOpacity(0.9),
              const Color(0xFF1A1A1A),
            ],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              Text(
                book.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'By ${book.author}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  _buildInfoItem(Icons.star, '${book.rating}', 'Rating'),
                  const SizedBox(width: 30),
                  _buildInfoItem(Icons.book, '${book.pages}', 'Pages'),
                  const SizedBox(width: 30),
                  _buildInfoItem(Icons.category, book.category, 'Category'),
                ],
              ),
              const SizedBox(height: 40),
              const Text(
                'Book Overview',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'This is a sample description of the book. It contains great and valuable content worth reading. This is placeholder text and can be replaced with the actual book description.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 16,
                  height: 1.6,
                ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    colors: [Colors.white, Colors.white.withOpacity(0.9)],
                  ),
                ),
                child: MaterialButton(
                  onPressed: () {
                    GoRouter.of(context).pushReplacement(AppRoutes.kHomeView);
                  },
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    'Start Reading',
                    style: TextStyle(
                      color: book.color,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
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

  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.7),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class BookData {
  final String title;
  final String author;
  final double rating;
  final Color color;
  final int pages;
  final String category;

  BookData({
    required this.title,
    required this.author,
    required this.rating,
    required this.color,
    required this.pages,
    required this.category,
  });
}
