
// ignore_for_file: non_constant_identifier_names, file_names

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/blocs/cart/cart_bloc.dart';
import 'package:fresh_track/models/cart_models.dart';
import 'package:fresh_track/models/product_models.dart';

class ProductdetailsScreen extends StatefulWidget {
  const ProductdetailsScreen({super.key, required this.product});

  final productModel product;

  @override
  State<ProductdetailsScreen> createState() =>
      _ProductdetailsScreenState();
}

class _ProductdetailsScreenState extends State<ProductdetailsScreen> {
  int quantity = 1;
  bool isFavorite = false;
  bool isFavoriteLoading = true;

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final List<String> _months = const [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  String _formatDate(DateTime date) =>
      '${date.day} ${_months[date.month - 1]} ${date.year}';

  // Check whether product already exists in Wishlist
  @override
  void initState() {
    super.initState();
    checkFavorite();
  }

  Future<void> checkFavorite() async {
    try {
      final doc = await firestore
          .collection('wishlist')
          .doc(widget.product.productId.toString())
          .get();

      if (!mounted) return;

      setState(() {
        isFavorite = doc.exists;
        isFavoriteLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        isFavoriteLoading = false;
      });
      debugPrint('Wishlist check error: $e');
    }
  }

  // Add or Remove product from Wishlist
  Future<void> toggleFavorite() async {
    final product = widget.product;
    final docRef = firestore
        .collection('wishlist')
        .doc(product.productId.toString());

    try {
      if (isFavorite) {
        await docRef.delete();

        if (!mounted) return;

        setState(() {
          isFavorite = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Removed from Wishlist')),
        );
      } else {
        await docRef.set({
          'productId': product.productId,
          'productName': product.productName,
          'productImage': product.productImage,
          'productPrice': product.productPrice,
        });

        if (!mounted) return;

        setState(() {
          isFavorite = true;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Added to Wishlist')),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Wishlist error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final stock = product.quantity;
    final double mrpPrice = (product.productPrice / 0.83).roundToDouble();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: const Color(0xFFFF6B00),
                size: 26,
              ),
              onPressed: isFavoriteLoading ? null : toggleFavorite,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.network(
                  product.productImage,
                  width: double.infinity,
                  height: 240,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) =>
                  const Icon(Icons.image_not_supported, size: 60),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              product.productName,
              style: const TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              '1 kg',
              style: TextStyle(fontSize: 15, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Text(
                  '₹${product.productPrice.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF28A745),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '₹${mrpPrice.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.grey.shade400,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F7ED),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '17% OFF',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF28A745),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 18,
                    color: Color(0xFFFF6B00),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Expiry Date: ${_formatDate(product.expiryDate)}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFD95300),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Description',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              product.productDescription,
              style: TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(
              top: BorderSide(color: Colors.grey.shade200),
            ),
          ),
          child: Row(
            children: [
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7F8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: quantity > 1
                          ? () {
                        setState(() {
                          quantity--;
                        });
                      }
                          : null,
                      icon: const Icon(Icons.remove, size: 20),
                    ),
                    Text(
                      '$quantity',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: quantity < stock
                          ? () {
                        setState(() {
                          quantity++;
                        });
                      }
                          : null,
                      icon: const Icon(Icons.add, size: 20),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: SizedBox(
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF28A745),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: stock > 0
                        ? () {
                      context.read<CartBloc>().add(
                        AddCartEvent(
                          cart: CartModels(
                            product: product,
                            cartQuantity: quantity,
                          ),
                        ),
                      );

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: const Color(0xFF28A745),
                          content: Text(
                            '${product.productName} ($quantity) added to cart',
                          ),
                        ),
                      );
                    }
                        : null,
                    child: Text(
                      stock > 0 ? 'Add to Cart' : 'Out of Stock',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
