part of 'featured_newset_cubit.dart';

sealed class FeaturedNewsetState extends Equatable {
  const FeaturedNewsetState();

  @override
  List<Object> get props => [];
}

final class FeaturedNewsetInitial extends FeaturedNewsetState {}

final class FeaturedNewsetLoading extends FeaturedNewsetState {}

final class FeaturedNewsetFailure extends FeaturedNewsetState {
  final String errorMessage;
  const FeaturedNewsetFailure(this.errorMessage);
  
}

final class FeaturedNewsetSucess extends FeaturedNewsetState {
  final List<BookModel> books;
  const FeaturedNewsetSucess(this.books);
}
