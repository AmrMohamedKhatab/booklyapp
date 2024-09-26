part of 'search_cubit.dart';

sealed class SearchBooksState extends Equatable {
  const SearchBooksState();

  @override
  List<Object> get props => [];
}

final class SearchBooksInitial extends SearchBooksState {}

final class SearchBooksLoading extends SearchBooksState {}

final class SearchBooksSucess extends SearchBooksState {
  final List<BookModel> books;
  const SearchBooksSucess(this.books);
}

final class SearchBooksFailure extends SearchBooksState {
  final String errorMessage;
  const SearchBooksFailure(this.errorMessage);
}
