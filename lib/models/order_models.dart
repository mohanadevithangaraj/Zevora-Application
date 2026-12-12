
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModels {
  final String orderId;
  final List<Map<String, dynamic>> products;
  final String deliveryAddress;
  final double totalAmount;
  final DateTime orderDate;
  final String orderStatus;

  OrderModels({
    required this.orderId,
    required this.products,
    required this.deliveryAddress,
    required this.totalAmount,
    required this.orderDate,
    required this.orderStatus,
  });


  factory OrderModels.fromJson(Map<String, dynamic> json, String id) {
    return OrderModels(
      orderId: json['orderId'] ?? '',
      products: List<Map<String, dynamic>>.from(json['products'] ?? []),
      deliveryAddress: json['deliveryAddress'] ?? '',
      totalAmount: (json['totalAmount'] as num).toDouble(),
      orderDate: json['orderDate'] is Timestamp
          ? (json['orderDate'] as Timestamp).toDate()
          : DateTime.now(),
      orderStatus: json['orderStatus'] ?? 'Confirmed your order',
    );
  }




  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'products': products,
      'deliveryAddress': deliveryAddress,
      'totalAmount': totalAmount,
      'orderDate': Timestamp.fromDate(orderDate),
      'orderStatus': orderStatus,
    };
  }


  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'products': products,
      'deliveryAddress': deliveryAddress,
      'totalAmount': totalAmount,
      'orderDate': orderDate,
      'orderStatus': orderStatus,
    };
  }

}


