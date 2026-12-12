
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fresh_track/widgets/bottom_navigation.dart';

// ignore: camel_case_types
class favorite_Screen extends StatefulWidget {
  const favorite_Screen({super.key});

  @override
  State<favorite_Screen> createState() => _favorite_ScreenState();
}

// ignore: camel_case_types
class _favorite_ScreenState extends State<favorite_Screen> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> removeFavorite(String documentId) async {
    await firestore.collection('wishlist').doc(documentId).delete();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Removed from Wishlist')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: bottom_navigation(index: 1),
      appBar: AppBar(
        title: const Text('Favorite'),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestore.collection('wishlist').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text('Something went wrong'),
            );
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                'No Favorite Products Yet',
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final favoriteProducts = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: favoriteProducts.length,
            itemBuilder: (context, index) {
              final document = favoriteProducts[index];
              final data = document.data() as Map<String, dynamic>;

              final String productName =
                  data['productName']?.toString() ?? 'Product';

              final String productImage =
                  data['productImage']?.toString() ?? '';

              final double productPrice =
                  (data['productPrice'] as num?)?.toDouble() ?? 0.0;

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: productImage.isNotEmpty
                      ? Image.network(
                    productImage,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        size: 40,
                      );
                    },
                  )
                      : const Icon(Icons.image, size: 40),
                  title: Text(
                    productName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '₹${productPrice.toStringAsFixed(2)}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
                    onPressed: () => removeFavorite(document.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
