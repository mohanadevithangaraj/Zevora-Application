
// ignore_for_file: depend_on_referenced_packages, non_constant_identifier_names


import 'package:fresh_track/models/cart_models.dart';
import 'package:fresh_track/models/product_models.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class CartDataBase {
  Database? _cartdatabase;


  Future<Database> initDatabase() async {

    String path = join(await getDatabasesPath(), 'cart.db');

    return await openDatabase(path, version: 1,
        onCreate: ( db,  version) async {
      await db.execute('''
      CREATE TABLE carts (
        productId INTEGER PRIMARY KEY,
        productName TEXT,
        productImage TEXT,
        productPrice REAL,
        cartQuantity INTEGER,
        expiryDate TEXT
      )
    ''');
    });
        }

  Future<Database> get cartdatabase async {
    if (_cartdatabase != null) {
      return _cartdatabase!;
    } else {
      _cartdatabase = await initDatabase();
      return _cartdatabase!;
    }
  }


  Future<bool> CartInsertData(CartModels cart) async {
    final db = await cartdatabase;

    try {
      await db.insert(
        'carts',
        {
          'productId': cart.product.productId,
          'productName': cart.product.productName,
          'productImage': cart.product.productImage,
          'productPrice': cart.product.productPrice,
          'cartQuantity': cart.cartQuantity,
          'expiryDate': cart.product.expiryDate.toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      return true;
    } catch (e) {
      print('Cart Insert Error: $e');
      return false;
    }
  }


  Future<bool> CartUpdateData(int productId, int newQuantity) async {
    try {
      final db = await cartdatabase;
      await db.update('carts', {'cartQuantity': newQuantity},
          where: 'productId = ?', whereArgs: [
            productId
          ]);
      return true;
    } catch (error) {
      print('Cart Update Error: $error');
      return false;
    }

  }

    Future<bool> CartDeleteData(int productId) async {
      try {
        final db = await cartdatabase;
        await db.delete('carts', where: 'productId = ?', whereArgs: [
          productId
        ]);
        return true;
      } catch (error) {
        print('Cart Delete Error: $error');
        return false;
      }
    }

    Future<bool> CartClearData() async {
      try {
        final db = await cartdatabase;
        await db.delete('carts');
        return true;
      } catch (error) {
        print('Cart Clear Error: $error');
        return false;
      }
    }


    Future<List<CartModels>> CartGetdata() async {
    try {
      final db = await cartdatabase;
      final List<Map<String, dynamic>> maps = await db.query('carts');
      return List.generate(maps.length, (index) {
        return CartModels(
          product: productModel(
            productId: maps[index]['productId'],
            productName: maps[index]['productName'],
            productImage: maps[index]['productImage'],
            categoryId: 0,
            productDescription: '',
            productPrice: maps[index]['productPrice'],
            quantity: 0,
            availability: 'In Stock',
            isAvailable: true,
            expiryDate: DateTime.parse(maps[index]['expiryDate']),
            productType: '',
          ),
          cartQuantity: maps[index]['cartQuantity'],
        );
      });
    } catch (error) {
      print('Cart Get Error: $error');
      return [];

    }
  }}






// class CartDataBase {
//   final FirebaseFirestore firestore = FirebaseFirestore.instance;
//
//   // // ADD TO CART
//   // Future<bool> CartInsertData(CartModels cart) async {
//   //   try {
//   //     await firestore.collection('carts').doc(
//   //         cart.product.productId.toString()).set({
//   //       'productId': cart.product.productId,
//   //       'productName': cart.product.productName,
//   //       'productImage': cart.product.productImage,
//   //       'productPrice': cart.product.productPrice,
//   //       'cartQuantity': cart.cartQuantity,
//   //       'expiryDate': Timestamp.fromDate(cart.product.expiryDate),
//   //     });
//   //     return true;
//   //   } catch (error) {
//   //     print('Cart Insert Error: $error');
//   //     return false;
//   //   }
//   // }
//   //
//   // // UPDATE CART QUANTITY
//   // Future<bool> CartUpdateData(int productId, int newQuantity) async {
//   //   try {
//   //     await firestore.collection('carts').doc(productId.toString()).update({
//   //       'cartQuantity': newQuantity,
//   //     });
//   //     return true;
//   //   } catch (error) {
//   //     print('Cart Update Error: $error');
//   //     return false;
//   //   }
//   // }
//   //
//   // // DELETE CART PRODUCT
//   // Future<bool> CartDeleteData(int productId) async {
//   //   try {
//   //     await firestore.collection('carts').doc(productId.toString()).delete();
//   //     return true;
//   //   } catch (error) {
//   //     print('Cart Delete Error: $error');
//   //     return false;
//   //   }
//   // }
//
//   Future<bool> CartClearData() async {
//     try {
//       await firestore.collection('carts').get().then((querySnapshot) {
//         querySnapshot.docs.forEach((doc) {
//           doc.reference.delete();
//         });
//       });
//       return true;
//     } catch (error) {
//       print('Cart Clear Error: $error');
//       return false;
//     }
//   }
//
//
//   // GET CART PRODUCTS
//   Future<List<CartModels>> CartGetdata() async {
//     try {
//       final snapshot = await firestore.collection('carts').get();
//       return snapshot.docs.map((doc)  {
//         final data = doc.data();
//         final product = productModel(
//           productId: (data['productId'] as num).toInt(),
//           productName: data['productName'] ?? '',
//           productImage: data['productImage'] ?? '',
//           categoryId: 0,
//           productDescription: '',
//           productPrice: (data['productPrice'] as num).toDouble(),
//           quantity: 0,
//           availability: 'In Stock',
//           isAvailable: true,
//           expiryDate: data['expiryDate'] is Timestamp ? (
//               data['expiryDate'] as Timestamp).toDate() : DateTime.now().add(
//               const Duration(days: 5)), productType: '',
//         );
//         return CartModels(
//           product: product,
//           cartQuantity: (data['cartQuantity'] as num).toInt(),
//           );
//       }).toList();
//     } catch (error) {
//       print('Cart Get Error: $error');
//       return [];
//     }
//   }
// }
