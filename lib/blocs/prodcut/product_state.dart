part of 'product_bloc.dart';
 class ProductState {}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}


//productLoaded
final class ProductLoaded extends ProductState {
   final List<productModel> products;

   ProductLoaded({
     required this.products});
}


//productError
final class ProductError extends ProductState {
   final String error;

   ProductError({
     required this.error});
}


