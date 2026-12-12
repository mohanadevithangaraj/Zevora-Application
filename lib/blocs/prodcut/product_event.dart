part of 'product_bloc.dart';

class ProductEvent {}


//ADD PRODUCT EVENT
class AddProductEvent extends ProductEvent {

  final productModel productss;


  AddProductEvent({

    required this.productss, required productModel product,
  });
}



//DELETE PRODUCT EVENT
class DeleteProductEvent extends ProductEvent {
  final productModel productss;
  DeleteProductEvent({
    required this.productss,
});
}




//UPDATE PRODUCT EVENT
  class UpdateProductEvent extends ProductEvent {
  final String productId;
  final String productName;
  final String productImage;
  final int categoryId;
  final String productDescription;
  final double productPrice;
  final int quantity;
  final String availability;
  final bool isAvailable;
  final DateTime expiryDate;
  final productModel productss;

  UpdateProductEvent({

    required this.productId,
    required this.productName,
    required this.productImage,
    required this.categoryId,
    required this.productDescription,
    required this.productPrice,
    required this.quantity,
    required this.availability,
    required this.isAvailable,
    required this.expiryDate,
    required this.productss,
  });
  }




  //GET PRODUCT EVENT
  class GetProductEvent extends ProductEvent {}




