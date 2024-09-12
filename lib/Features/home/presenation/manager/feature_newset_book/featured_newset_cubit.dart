import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../../core/errors/failure.dart';
import '../../../data/models/book_model/book_model.dart';
import '../../../data/repos/home_repo.dart';

part 'featured_newset_state.dart';

class FeaturedNewsetCubit extends Cubit<FeaturedNewsetState> {
  FeaturedNewsetCubit(this.homeRepo) : super(FeaturedNewsetInitial());
  final HomeRepo homeRepo;

  Future<void> fetchNewsetBooks() async {
    emit(FeaturedNewsetLoading());
    try {
      Either<Failure, List<BookModel>> result =
          await homeRepo.fetchNewsetBooks();
      result.fold((failure) {
        emit(FeaturedNewsetFailure(failure.errorMessage));
      }, (success) => emit(FeaturedNewsetSucess(success)));
    } catch (e) {
      emit(FeaturedNewsetFailure(e.toString()));
    }
  }
}
