import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/blocs/cart/cart_bloc.dart';
import 'package:fresh_track/blocs/order/order_bloc.dart';
import 'package:fresh_track/models/cart_models.dart';
import 'package:fresh_track/models/order_models.dart';
import 'package:fresh_track/widgets/bottom_navigation.dart';

class OrderScreen extends StatefulWidget {
  final List<CartModels> checkoutCarts;
  const OrderScreen({super.key, this.checkoutCarts = const []});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final TextEditingController addressController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  bool isConfirmed = false;
  late String generatedOrderId;
  final DateTime now = DateTime.now();

  @override
  void initState() {
    super.initState();
    generatedOrderId =
    '#ZEV${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    if (widget.checkoutCarts.isEmpty) {
      context.read<OrderBloc>().add(GetOrderEvent());
    }
  }

  void _confirmOrder(double totalAmount) {
    if (addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter delivery address')),
      );
      return;
    }

    final items = widget.checkoutCarts.map((c) => {
      'productId': c.product.productId,
      'productName': c.product.productName,
      'productImage': c.product.productImage,
      'productPrice': c.product.productPrice,
      'quantity': c.cartQuantity,
    }).toList();

    final order = OrderModels(
      orderId: generatedOrderId,
      products: items,
      deliveryAddress: addressController.text.trim(),
      totalAmount: totalAmount,
      orderDate: now,
      orderStatus: 'Order Confirmed',
    );

    context.read<OrderBloc>().add(AddOrderEvent(order: order));
  }

  @override
  Widget build(BuildContext context) {
    final isCheckoutMode = widget.checkoutCarts.isNotEmpty;

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: isCheckoutMode ? null : const bottom_navigation(index: 3),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          isCheckoutMode ? 'Order Details' : 'My Orders',
          style: const TextStyle(
              color: Colors.black, fontSize: 20,
              fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: isCheckoutMode ? _buildCheckoutView() : _buildOrdersHistoryView(),
    );
  }

  Widget _buildCheckoutView() {
    final totalAmount = widget.checkoutCarts.fold<double>(
      0, (sum, c) => sum + (c.product.productPrice * c.cartQuantity),
    );

    return BlocConsumer<OrderBloc, OrderState>(
      listener: (context, state) {

        if (state is OrderSuccess) {
          setState(() {
            isConfirmed = true;
          });

          context.read<CartBloc>().add(ClearCartEvent());
        }

        if (state is OrderError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error)),
          );
        }
      },
      builder: (context, state) {
        final isLoading = state is OrderLoading;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Order ID Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7F8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [




                    Text('Order ID', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text(generatedOrderId,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text('Placed on', style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    const SizedBox(height: 4),
                    Text('${now.day}/${now.month}/${now.year}',
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              if (!isConfirmed)
                TextField(
                  controller: nameController,
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(
                    hintText: 'Enter full  Name',
                    labelText: 'Full Name',
                    prefixIcon: const Icon(Icons.person, color: Color(0xFFFF6B00)),
                    filled: true,
                    fillColor: const Color(0xFFF6F7F8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                  SizedBox(height: 10),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: 'Phone Number',
                  hintText: 'Enter phone number',
                  prefixIcon: const Icon(Icons.phone, color: Color(0xFFFF6B00)),
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),
              TextField(
                controller: addressController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Enter full delivery address',
                  labelText: 'Delivery Address',
                  prefixIcon: const Icon(Icons.location_on_outlined, color: Color(0xFFFF6B00)),
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),



              const SizedBox(height: 18),
              const Text('Items', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),

              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.checkoutCarts.length,
                separatorBuilder: (_, __) => const Divider(height: 20),
                itemBuilder: (context, index) {
                  final c = widget.checkoutCarts[index];
                  return Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(c.product.productImage,
                            width: 55, height: 55, fit: BoxFit.cover),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(c.product.productName,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                            Text('${c.cartQuantity} kg',
                                style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                          ],
                        ),
                      ),
                      Text(
                        '₹${(c.product.productPrice * c.cartQuantity).toStringAsFixed(0)}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                    ],
                  );
                },
              ),

              const Divider(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Amount',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text('₹${totalAmount.toStringAsFixed(0)}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 24),

              if (isConfirmed)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F7ED),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_outline, color: Color(0xFF28A745)),
                      SizedBox(width: 8),
                      Text(
                        'Order Confirmed',
                        style: TextStyle(
                            color: Color(0xFF28A745), fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                )
              else
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF28A745),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: isLoading ? null : () => _confirmOrder(totalAmount),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Confirm Order',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }


  Widget _buildOrdersHistoryView() {
    return BlocBuilder<OrderBloc, OrderState>(
      builder: (context, state) {
        if (state is OrderLoading || state is OrderInitial) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF28A745)),
          );
        }

        if (state is OrderLoaded) {
          if (state.orders.isEmpty) {
            return const Center(child: Text('No orders placed yet'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 15),
            itemBuilder: (context, index) {
              final ord = state.orders[index];

              // Total number of individual items
              final totalItems = ord.products.fold<int>(
                0,
                    (sum, item) =>
                sum + (int.tryParse(
                  item['quantity'].toString(),
                ) ?? 0),
              );

              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F7F8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Order ID and status
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        Expanded(
                          child: Text(
                            ord.orderId,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F7ED),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            ord.orderStatus,
                            style: const TextStyle(
                              color: Color(0xFF28A745),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),

                    Column(
                      children: [
                        Text('Placed on', style: TextStyle(color: Colors.black, fontSize: 18,fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('${now.day}/${now.month}/${now.year}',
                            style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),

                    const Divider(height: 25),

                    // All ordered products
                    ...ord.products.map((item) {
                      final image =
                          item['productImage']?.toString() ?? '';
                      final name =
                          item['productName']?.toString() ?? 'Product';
                      final quantity =
                          int.tryParse(item['quantity'].toString()) ?? 0;
                      final price =
                          double.tryParse(item['productPrice'].toString()) ?? 0;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: image.isNotEmpty
                                  ? Image.network(
                                image,
                                width: 65,
                                height: 65,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stack) {
                                  return Container(
                                    width: 65,
                                    height: 65,
                                    color: Colors.grey.shade200,
                                    child: const Icon(
                                      Icons.image_not_supported,
                                      color: Colors.grey,
                                    ),
                                  );
                                },
                              )
                                  : Container(
                                width: 65,
                                height: 65,
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Quantity: $quantity kg',
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    'Price: ₹${price.toStringAsFixed(0)} / kg',
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              '₹${(price * quantity).toStringAsFixed(0)}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    const Divider(height: 15),

                    // Total item count
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Items',
                          style: TextStyle(fontSize: 14),
                        ),
                        Text(
                          '$totalItems items',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Delivery address
                    Text(
                      'Delivery Address: ${ord.deliveryAddress}',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 13,
                      ),
                    ),

                    const Divider(height: 22),

                    // Grand total
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total Amount',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '₹${ord.totalAmount.toStringAsFixed(0)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Color(0xFF28A745),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        }

        return const SizedBox();
      },
    );
  }

}