import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/errors/failure.dart';
import '../../../data/models/book_model/book_model.dart';
import '../../../data/repos/home_repo.dart';

part 'simalr_books_state.dart';

class SimilrBooksCubit extends Cubit<SimalrBooksState> {
  SimilrBooksCubit(this.homeRepo) : super(SimilrBooksInitial());
  final HomeRepo homeRepo;

  Future<void> fetchSimilarBooks({required String catgory}) async {
    emit(SimilrBooksLoading());
    try {
      Either<Failure, List<BookModel>> result =
          await homeRepo.fetchSimilarBooks(catgory: catgory);
      result.fold((failure) {
        emit(SimilrBooksFaiulre(errorMessage: failure.errorMessage));
      }, (success) => emit(SimilrBooksSucess(books: success)));
    } catch (e) {
      emit(SimilrBooksFaiulre(errorMessage: e.toString()));
    }
  }
}
