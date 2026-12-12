// ignore_for_file: prefer_typing_uninitialized_variables

// ignore_for_file: camel_case_types

// ignore_for_file: non_constant_identifier_names
import 'package:cloud_firestore/cloud_firestore.dart';

class productModel{
  final  int productId;
  final  String productName;
  final  String productImage;
  final int categoryId;
  final String productDescription;
  final double productPrice;
  final int quantity;
  final String availability;
  // ignore: strict_top_level_inference
  final bool isAvailable;
  final String productType;
  final DateTime expiryDate;


  productModel({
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
   required this.productType
});



  factory productModel.fromJsonProduct(Map<String, dynamic> json) {
    print('JSON DATA: $json');
    return productModel(
        productId: json['productId'].toInt(),
        productName: json['productName'] ?? '',
        productImage: json['productImage'] ?? '',
        categoryId: (json['categoryId'] as num).toInt(),
        productDescription: json['productDescription'] ?? '',
        productPrice: json['productPrice'].toDouble(),
        quantity: json['quantity'].toInt(),
        availability: json['availability'] ?? 'InStock',
        isAvailable: json['isAvailable'] ?? true,
       // expiryDate: json['expiryDate'] as Timestamp).toDate()
        productType: json['productType'] ?? 'All',
        expiryDate: json['expiryDate'] is Timestamp
            ? (json['expiryDate'] as Timestamp).toDate()
            : DateTime.now().add(const Duration(days: 5)),
    );

  }

  Map<String, dynamic> ProducttoJsonUpdate() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'categoryId': categoryId,
      'productDescription': productDescription,
      'productPrice': productPrice,
      'quantity': quantity,
      'availability': availability,
      'isAvailable': isAvailable,
      'productType': productType,
      'expiryDate': Timestamp.fromDate(expiryDate)
    };
  }

    Map<String, dynamic> ProducttoJsonAdd(){
      return{

        'productName':productName,
        'productImage':productImage,
        'categoryId':categoryId,
        'productDescription':productDescription,
        'productPrice':productPrice,
        'quantity':quantity,
        'availability':availability,
        'isAvailable':isAvailable,
        'productType':productType,
        'expiryDate': Timestamp.fromDate(expiryDate)
      };

    }
    }

