// ignore_for_file: depend_on_referenced_packages

// ignore_for_file: duplicate_ignore, no_leading_underscores_for_local_identifiers

// ignore_for_file: no_leading_underscores_for_local_identifiers

import 'package:bloc/bloc.dart';
import 'package:fresh_track/models/cart_models.dart';
import 'package:fresh_track/services/cart_services.dart';
part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartDataBase cartDataBase = CartDataBase();

  CartBloc() : super(CartInitial()) {
    on<AddCartEvent>(_addCartBloc);
    on<UpdateCartEvent>(_updateCartBloc);
    on<DeleteCartEvent>(_deleteCartBloc);
    on<GetCartEvent>(_getCartBloc);
    on<ClearCartEvent>(_clearCartBloc);
  }

  //ADD THO THE ADD CART BLOC
  Future<void> _addCartBloc(AddCartEvent event, Emitter<CartState> emit) async {
    emit(CartLoading(message: 'Adding to cart...'));
    try {
      final bool isAdded = await cartDataBase.CartInsertData(event.cart);
      print('Cart Added: $isAdded');
      if (isAdded) {
        add(GetCartEvent());
      }
      else {
        emit(CartError(error: 'Failed to add cart'));
      }
    } catch (error) {
      print('Error: $error');
      emit(CartError(error: error.toString()));
    }
  }

  //UPDATE THE CART BLOC
    Future<void> _updateCartBloc(UpdateCartEvent event,
        Emitter<CartState> emit) async {
      emit(CartLoading(message: 'Updating cart...'));
      try {
        final bool isUpdated = await cartDataBase.CartUpdateData(
            event.productId, event.newQuantity);

        print('Cart Updated: $isUpdated');
        if (isUpdated) {
          add(GetCartEvent());
        }
        else {
          emit(CartError(error: 'Failed to update cart'));
        }
      } catch (error) {
        print('Error: $error');
        emit(CartError(error: error.toString()));
      }
    }



//DELETE THE CART BLOC
  Future<void> _deleteCartBloc(DeleteCartEvent event, Emitter<CartState> emit) async{

    emit(CartLoading(message: 'Deleting from cart...'));
    try{
      final bool isDeleted = await cartDataBase.CartDeleteData(event.productId);
      print('Cart Deleted: $isDeleted');
      if(isDeleted){
        add(GetCartEvent());
      }
      else{
        emit(CartError(error: 'Failed to delete cart'));
      }
      }catch(error){
      print('Error: $error');
      emit(CartError(error: error.toString()));
    }
  }

  //GET THE CART BLOC
  Future<void> _getCartBloc(GetCartEvent event, Emitter<CartState> emit) async{
    emit(CartLoading(message: 'Loading cart...'));
    try{
      final List<CartModels> carts = await cartDataBase.CartGetdata();
      emit(CartLoaded(carts: carts));
      }catch(error){
      print('Error: $error');
      emit(CartError(error: error.toString()));
    }
  }

  Future<void> _clearCartBloc(
      ClearCartEvent event,
      Emitter<CartState> emit,
      ) async {
    try {
      final result = await cartDataBase.CartClearData();

      if (result) {
        emit(CartLoaded(carts: []));
      } else {
        emit(CartError(error: 'Failed to clear cart'));
      }
    } catch (e) {
      emit(CartError(error: e.toString()));
    }
  }
}




