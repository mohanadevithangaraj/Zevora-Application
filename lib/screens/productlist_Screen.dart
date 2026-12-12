// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/blocs/cart/cart_bloc.dart';
import 'package:fresh_track/blocs/prodcut/product_bloc.dart';
import 'package:fresh_track/models/cart_models.dart';
import 'package:fresh_track/screens/add_Category_Screen.dart';
import 'package:fresh_track/screens/cart_shopping.dart';
import 'package:fresh_track/screens/productDetails_Screen.dart';
import 'package:fresh_track/widgets/bottom_navigation.dart';

class ProductlistScreen extends StatefulWidget {
  final int categoryId;
  final String categoryName;

  const ProductlistScreen({
    super.key,
    required this.categoryId,
    this.categoryName = 'Vegetables',
  });

  @override
  State<ProductlistScreen> createState() => _ProductlistScreenState();
}

class _ProductlistScreenState extends State<ProductlistScreen> {
  String selectedFilter = 'All';

  final List<String> _months = const [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  String _formatDate(DateTime date) =>
      '${date.day} ${_months[date.month - 1]} ${date.year}';

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(GetProductEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const bottom_navigation(index: 1),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.categoryName,
          style: const TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Color(0xFF28A745), size: 25),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddProductScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black87, size: 24),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const CartScreen()),
            ),
          ),
        ],
      ),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state is ProductInitial || state is ProductLoading) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF28A745)));
          }
          if (state is ProductError) {
            return Center(child: Text('Error: ${state.error}'));
          }
          if (state is ProductLoaded) {
            final categoryProducts = state.products
                .where((p) => p.categoryId == widget.categoryId)
                .toList();

            if (categoryProducts.isEmpty) {
              return const Center(child: Text('No products found in this category'));
            }

            final Set<String> typeSet = {'All'};
            for (var p in categoryProducts) {
              if (p.productType.trim().isNotEmpty) typeSet.add(p.productType.trim());
            }
            final filterTabs = typeSet.toList();

            final filteredProducts = selectedFilter == 'All'
                ? categoryProducts
                : categoryProducts
                .where((p) => p.productType.toLowerCase() == selectedFilter.toLowerCase())
                .toList();

            return Column(
              children: [
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: filterTabs.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final tab = filterTabs[index];
                      final isSelected = selectedFilter == tab;
                      return ChoiceChip(
                        label: Text(tab),
                        selected: isSelected,
                        showCheckmark: false,
                        onSelected: (_) => setState(() => selectedFilter = tab),
                        selectedColor: const Color(0xFF28A745),
                        backgroundColor: const Color(0xFFF6F7F8),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                            color: isSelected ? const Color(0xFF28A745) : Colors.grey.shade300,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: filteredProducts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final product = filteredProducts[index];
                      return GestureDetector(
                        // Opens Product Details Screen
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductdetailsScreen(product: product),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.grey.shade200),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  product.productImage,
                                  width: 78,
                                  height: 78,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 50),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.productName,
                                      style: const TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 2),
                                    Text('1 kg',
                                        style:
                                        TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                                    const SizedBox(height: 4),
                                    Text(
                                      '₹${product.productPrice.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF28A745),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding:
                                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFF3E8),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        'Expiry: ${_formatDate(product.expiryDate)}',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFD95300),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  context.read<CartBloc>().add(
                                    AddCartEvent(
                                      cart: CartModels(product: product, cartQuantity: 1),
                                    ),
                                  );
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: const Color(0xFF28A745),
                                      content: Text('${product.productName} added to cart'),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF28A745),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.add, color: Colors.white, size: 20),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}