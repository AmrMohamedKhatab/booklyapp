import 'package:bloc/bloc.dart';
import 'package:booklyapp/Features/home/data/repos/home_repo.dart';
import 'package:booklyapp/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import '../../../data/models/book_model/book_model.dart';
part 'featured_books_state.dart';

class FeaturedBooksCubit extends Cubit<FeaturedBooksState> {
  FeaturedBooksCubit(this.homeRepo) : super(FeaturedBooksInitial());
  final HomeRepo homeRepo;

  Future<void> fetchFeaturedBooks() async {
    emit(FeaturedBooksLoading());
    try {
      Either<Failure, List<BookModel>> result =
          await homeRepo.fetchFeaturedBooks();
      result.fold((failure) {
        emit(FeaturedBooksFailure(failure.errorMessage));
      }, (success) => emit(FeaturedBooksSucess(success)));
    } catch (e) {
      emit(FeaturedBooksFailure(e.toString()));
    }
  }
}
