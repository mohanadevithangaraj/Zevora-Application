part of 'cart_bloc.dart';


 class CartState {}

class CartInitial extends CartState {}

//ADD CART STATE

class CartLoading extends CartState{
  final String message;
  CartLoading({required this.message});
}


//UPDATE CART STATE

class CartLoaded extends CartState{
  final List<CartModels> carts;
  CartLoaded({required this.carts});
}


//DELETE CART STATE

class CartError extends CartState{
  final String error;
  CartError({required this.error});
}

