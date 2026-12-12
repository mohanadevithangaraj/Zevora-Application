import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fresh_track/blocs/category/category_bloc.dart';
import 'package:fresh_track/blocs/category/category_event.dart';
import 'package:fresh_track/blocs/prodcut/product_bloc.dart';
import 'package:fresh_track/models/product_models.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final nameController = TextEditingController();
  final descController = TextEditingController();
  final imageController = TextEditingController();
  final priceController = TextEditingController();
  final qtyController = TextEditingController();

  int? selectedCategoryId;
  String? selectedCategoryName;
  String selectedProductType = 'All';
  DateTime selectedExpiryDate = DateTime.now().add(const Duration(days: 5));

  final List<String> productTypes = ['All','Vegetables' ,'Fruits','Leafy Greens', 'Root Vegetables', 'Organic', 'Seasonal','Exotic Vegetables',
  'Herbs and Aromatics','Grains and Cereals', 'Pulses and Lentils', 'Dairy Products', 'Nuts and Seeds', 'Spices and Condiments', ];

  @override
  void initState() {
    super.initState();
    context.read<CategoryBloc>().add(GetCategoryEvent());
  }

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    imageController.dispose();
    priceController.dispose();
    qtyController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedExpiryDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => selectedExpiryDate = picked);
  }

  void _addProduct() {
    if (selectedCategoryId == null ||
        nameController.text.trim().isEmpty ||
        priceController.text.trim().isEmpty ||
        qtyController.text.trim().isEmpty ||
        imageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields & select category')),
      );
      return;
    }

    final newProduct = productModel(
      productId: DateTime.now().microsecondsSinceEpoch,
      productName: nameController.text.trim(),
      productImage: imageController.text.trim(),
      categoryId: selectedCategoryId!,
      productDescription: descController.text.trim(),
      productPrice: double.tryParse(priceController.text.trim()) ?? 0,
      quantity: int.tryParse(qtyController.text.trim()) ?? 1,
      availability: 'In Stock',
      isAvailable: true,
      productType: selectedProductType,
      expiryDate: selectedExpiryDate,
    );

    // Fixed: Pass newProduct to productss parameter
    context.read<ProductBloc>().add(AddProductEvent(productss: newProduct, product: newProduct));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black87, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Product',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocListener<ProductBloc, ProductState>(
        listener: (context, state) {
          if (state is ProductLoaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                backgroundColor: Color(0xFF28A745),
                content: Text('Product added to Firebase!'),
              ),
            );
            Navigator.pop(context);
          } else if (state is ProductError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(backgroundColor: Colors.red, content: Text(state.error)),
            );
          }
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //1. Category Dropdown
         // மேலே state-ல் இதைச் சேர்க்கவும்

// 1. Category Dropdown
            BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            if (state is CategoryLoaded) {
              return DropdownButtonFormField<String>(
                value: selectedCategoryName,
                hint: const Text('Select Category'),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: state.categories
                    .map((c) => DropdownMenuItem<String>(
                  value: c.categoryName,
                  child: Text(c.categoryName),
                ))
                    .toList(),
                onChanged: (val) {
                  setState(() {
                    selectedCategoryName = val;
                    final matched = state.categories.firstWhere((c) => c.categoryName == val);
                    selectedCategoryId = matched.categoryId;
                  });
                },
              );
            }
            return const LinearProgressIndicator();
          },
          ),
              const SizedBox(height: 14),

              // 2. Product Name
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: 'Product Name (e.g. Tomato)',
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // 3. Product Type
              DropdownButtonFormField<String>(
                value: selectedProductType,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: productTypes.map((t) => DropdownMenuItem(
                    value: t, child: Text('Type: $t')))
                    .toList(),
                onChanged: (val) => setState(() => selectedProductType = val!),
              ),
              const SizedBox(height: 14),

              // 4. Price & Stock
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: priceController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hintText: 'Price (₹) / ml',
                        filled: true,
                        fillColor: const Color(0xFFF6F7F8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: qtyController,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        hintText: 'Stock (kg)',
                        filled: true,
                        fillColor: const Color(0xFFF6F7F8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // 5. Image URL
              TextField(
                controller: imageController,
                decoration: InputDecoration(
                  hintText: 'Image URL (https://...)',
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // 6. Description
              TextField(
                controller: descController,
                maxLines: 2,
                decoration: InputDecoration(
                  hintText: 'Product Description',
                  filled: true,
                  fillColor: const Color(0xFFF6F7F8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // 7. Expiry Date Picker
              ListTile(
                tileColor: const Color(0xFFFFF3E8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                title: Text(
                  'Expiry Date: ${selectedExpiryDate.day}/${selectedExpiryDate.month}/${selectedExpiryDate.year}',
                  style: const TextStyle(
                    color: Color(0xFFD95300),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(Icons.calendar_today, color: Color(0xFFFF6B00)),
                onTap: _pickDate,
              ),
              const SizedBox(height: 24),

              // 8. Save Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF28A745),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _addProduct,
                  child: const Text(
                    'Save Product',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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