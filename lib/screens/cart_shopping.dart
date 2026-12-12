import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/blocs/cart/cart_bloc.dart';
import 'package:fresh_track/screens/order_Screen.dart' show OrderScreen;
import 'package:fresh_track/screens/order_screen.dart' hide OrderScreen;
import 'package:fresh_track/widgets/bottom_navigation.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final TextEditingController couponController = TextEditingController();
  double discount = 0;

  final List<String> _months = const [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];

  String _formatDate(DateTime date) =>
      '${date.day} ${_months[date.month - 1]} ${date.year}';

  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(GetCartEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: const bottom_navigation(index: 2),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
              Icons.arrow_back,
              color: Colors.black87),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: const Text(
          'My Cart',
          style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoading || state is CartInitial) {
            return const Center(child: CircularProgressIndicator(
                color: Color(0xFF28A745)));
          }
          if (state is CartError) {
            return Center(
                child: Text(state.error));
          }
          if (state is CartLoaded) {
            if (state.carts.isEmpty) {
              return const Center(
                  child: Text('Your cart is empty'));
            }

            final subtotal = state.carts.fold<double>(
              0, (sum, c) => sum + (c.product.productPrice * c.cartQuantity),
            );
            const deliveryFee = 10.0;
            final total = (subtotal + deliveryFee - discount).clamp(0.0, double.infinity);

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.carts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final cart = state.carts[index];
                      return Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                cart.product.productImage,
                                width: 62,
                                height: 62,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                    Icons.image, size: 50),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(cart.product.productName,
                                      style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold)),
                                  Text('1 kg',
                                      style: TextStyle(
                                          fontSize: 12.5,
                                          color: Colors.grey.shade600)),
                                  Text(
                                    '₹${cart.product.productPrice.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF28A745),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFF3E8),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      'Expiry: ${_formatDate(
                                          cart.product.expiryDate)}',
                                      style: const TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFD95300),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () => context.read<CartBloc>().add(
                                    DeleteCartEvent(productId: cart.product.productId),
                                  ),
                                  child: Icon(
                                      Icons.delete_outline,

                                      size: 30,
                                      color: Colors.red),
                                ),
                                const SizedBox(height: 25),
                                Row(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        if (cart.cartQuantity > 1) {
                                          context.read<CartBloc>().add(
                                            UpdateCartEvent(
                                              productId: cart.product.productId,
                                              newQuantity: cart.cartQuantity - 1,
                                            ),
                                          );
                                        }
                                      },
                                      child: const Icon(Icons.remove, size: 25),
                                    ),

                                    SizedBox(width: 10),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 10),
                                      child: Text('${cart.cartQuantity}',
                                          style: const TextStyle(fontWeight: FontWeight.bold)),
                                    ),

                                    SizedBox(width: 10),
                                    InkWell(
                                      onTap: () => context.read<CartBloc>().add(
                                        UpdateCartEvent(
                                          productId: cart.product.productId,
                                          newQuantity: cart.cartQuantity + 1,
                                        ),
                                      ),
                                      child: const Icon(Icons.add, size: 25),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 18),
                  const Text('Apply Coupon',
                      style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: couponController,
                          decoration: InputDecoration(
                            hintText: 'Enter coupon code',
                            filled: true,
                            fillColor: const Color(0xFFF6F7F8),
                            contentPadding:
                            const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 10),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFD8F0DF),
                          foregroundColor: const Color(0xFF28A745),
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 13),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: () {
                          if (couponController.text.trim().toUpperCase() == 'FRESH10') {
                            setState(() => discount = 10);
                          }
                        },
                        child: const Text('Apply', style: TextStyle(
                            fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal'),
                      Text('₹${subtotal.toStringAsFixed(0)}'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Delivery Fee'),
                      Text('₹10'),
                    ],
                  ),
                  const Divider(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total',
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold)),
                      Text('₹${total.toStringAsFixed(0)}',
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),

                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF28A745),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => OrderScreen(checkoutCarts: state.carts),
                        ),
                      ),
                      child: const Text('Proceed to Checkout',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}