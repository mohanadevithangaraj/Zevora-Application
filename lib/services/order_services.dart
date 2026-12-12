
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fresh_track/models/order_models.dart';

class OrderDataBase {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  // ADD ORDER
  Future<bool> OrderInsertData(OrderModels order) async {
    try {
      await firestore.collection('orders').add({
        'orderId': order.orderId,
        'products': order.products,
        'deliveryAddress': order.deliveryAddress,
        'totalAmount': order.totalAmount,
        'orderDate': Timestamp.fromDate(order.orderDate),
        'orderStatus': order.orderStatus,
      });

      return true;
    } catch (error) {
      print('Order Insert Error: $error');
      rethrow;
    }
  }

  // GET ORDERS
  Future<List<OrderModels>> OrderGetdata() async {
    try {
      final snapshot = await firestore
          .collection('orders')
          .orderBy('orderDate', descending: true)
          .get();

      return snapshot.docs.map((doc) {
        return OrderModels.fromJson(
          doc.data(),
          doc.id,
        );
      }).toList();

    } catch (error) {
      print('Order Get Error: $error');
      rethrow;
    }
  }
}
