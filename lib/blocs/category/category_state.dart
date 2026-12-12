
part of 'category_bloc.dart';


class CategoryState {}

final class CategoryInitial extends CategoryState {}

final class CategoryLoading extends CategoryState {}


final class CategoryAddSuccess extends CategoryState {}


//CategoryLoaded
final class CategoryLoaded extends CategoryState {
  final List<CategoriesModels> categories;

  CategoryLoaded({
    required this.categories});
}




//CategoryError
final class CategoryError extends CategoryState {
  final String error;
  CategoryError({required this.error});
}
