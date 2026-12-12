

// ignore_for_file: non_constant_identifier_names, unused_import, duplicate_ignore, deprecated_member_use

// ignore_for_file: deprecated_member_use



import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fresh_track/models/product_models.dart';
import 'package:sqflite/sqflite.dart';

class ProductDataBase{
 final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<bool> ProductInsertData(productModel productss) async {
    try{
       final productInsert = await  firestore.collection(
           'product').add (productss.ProducttoJsonAdd());
      print('Product Added with ID: ${productInsert.id}');
      return true;
    }
    catch(IProduct){
      print('Error: $IProduct');
      return false;
    }
    }


    Future<List<productModel>> ProductGetdata() async {
    try{
      final snapshot = await firestore.collection('product').get();
      // ignore: unused_local_variable
    //  return snapshot.docs.map((doc) => productModel.fromJsonProduct(doc.data())).toList();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return productModel.fromJsonProduct({
          ...data,
          'productId': data['productId'] ?? doc.id.hashCode,
        });
      }).toList();
    }
    catch(GetProduct){
      print('Error: $GetProduct');
      return [];
    }
  }


  Future<bool> ProductUpdateData(productModel productss) async {
    try{
     await firestore.collection('product').doc(
        productss.productId.toString()).update(
        productss.ProducttoJsonUpdate());
      print('Product Updated');
      return true;
    }
    catch(IProduct){
      print('Error: $IProduct');
      return false;
    }
    }


    Future<bool> ProductDeleteData(productModel productss) async {
    try{
      await firestore.collection('product').doc(
        productss.productId.toString()).delete();
      print('Product Deleted');
      return true;
    }
    catch(IProduct){
      print('Error: $IProduct');
      return false;
    }
  }
}