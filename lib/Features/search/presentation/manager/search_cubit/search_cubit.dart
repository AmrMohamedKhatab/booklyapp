import 'package:booklyapp/Features/home/data/repos/home_repo.dart';
import 'package:booklyapp/Features/search/data/repos/search_repo.dart';
import 'package:booklyapp/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../home/data/models/book_model/book_model.dart';
part 'search_state.dart';

class SearchCubit extends Cubit<SearchBooksState> {
  SearchCubit(this.searchRepo) : super(SearchBooksInitial());
  final SearchRepo searchRepo;
  String saveValue = '';
  Future<void> fetchSearchedBooks(
      {required String catogry, String? savedValue}) async {
    emit(SearchBooksLoading());
    try {
      Either<Failure, List<BookModel>> result = await searchRepo.searchBooks(
          catgory:
              savedValue == null || savedValue.isEmpty ? catogry : savedValue);
      result.fold((failure) {
        emit(SearchBooksFailure(failure.errorMessage));
      }, (success) => emit(SearchBooksSucess(success)));
    } catch (e) {
      emit(SearchBooksFailure(e.toString()));
    }
  }
}
