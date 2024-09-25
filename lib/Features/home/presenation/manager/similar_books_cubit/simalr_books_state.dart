part of 'simalr_books_cubit.dart';

sealed class SimalrBooksState extends Equatable {
  const SimalrBooksState();

  @override
  List<Object> get props => [];
}

final class SimilrBooksInitial extends SimalrBooksState {}

final class SimilrBooksLoading extends SimalrBooksState {}

final class SimilrBooksFaiulre extends SimalrBooksState {
  final String errorMessage;
  const SimilrBooksFaiulre({required this.errorMessage});
}

final class SimilrBooksSucess extends SimalrBooksState {
  final List<BookModel> books;
  const SimilrBooksSucess({required this.books});
}
