part of 'cart_bloc.dart';

class CartEvent {}

//ADD CART EVENT
  class AddCartEvent extends CartEvent {
  final CartModels cart;

  AddCartEvent({
    required this.cart});
}


//UPDATE CART EVENT
class UpdateCartEvent extends CartEvent {
  final int productId;
  final int newQuantity;

  UpdateCartEvent({
    required this.productId,
    required this.newQuantity});
}


//DELETE CART EVENT
class DeleteCartEvent extends CartEvent {
  final  int productId;

  DeleteCartEvent({
    required this.productId});

}


//GET CART EVENT
class GetCartEvent extends CartEvent {}

class ClearCartEvent extends CartEvent {}

