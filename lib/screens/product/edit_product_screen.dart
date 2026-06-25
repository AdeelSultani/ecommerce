import 'dart:io';
import 'package:ecommerce/app_theme.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/provider/product_provider.dart';

import 'package:ecommerce/utils/screen_size.dart';
import 'package:ecommerce/widgets/custombutton.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class EditProductScreen extends StatefulWidget {
  final ProductModel product;

  const EditProductScreen({super.key, required this.product});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  late TextEditingController _categoryController;
  late TextEditingController _descriptionController;
  late TextEditingController _stockController;
  late bool _featured;

  File? _selectedImage; // ✅ null rahega agar user nayi image select na kare
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // ✅ Existing product data se fields fill kar do
    _nameController = TextEditingController(text: widget.product.name);
    _priceController = TextEditingController(text: widget.product.price.toString());
    _categoryController = TextEditingController(text: widget.product.category);
    _descriptionController = TextEditingController(text: widget.product.description);
    _stockController = TextEditingController(text: widget.product.stock.toString());
    _featured = widget.product.featured;
  }

  Future<void> _showImageSourceDialog() async {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery se chuno'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera se khinchein'),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source, imageQuality: 80);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  void _handleUpdate() async {
    if (!_formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final productProvider = Provider.of<ProductProvider>(context, listen: false);

    final success = await productProvider.updateProduct(
      productId: widget.product.id,
      name: _nameController.text.trim(),
      price: _priceController.text.trim(),
      category: _categoryController.text.trim(),
      description: _descriptionController.text.trim(),
      stock: _stockController.text.trim(),
      featured: _featured,
      imageFile: _selectedImage, // null ho to backend purani image rakhega
      token: authProvider.token ?? '',
    );

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product update ho gaya')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Update nahi ho saka')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Product')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenSize.width * 0.04),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // ✅ Image preview — nayi select ki hui ho to wo dikhao, warna purani (network) dikhao
              GestureDetector(
                onTap: _showImageSourceDialog,
                child: Container(
                  height: ScreenSize.height * 0.2,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: _selectedImage != null
                        ? Image.file(_selectedImage!, fit: BoxFit.cover)
                        : (widget.product.imageUrl.isNotEmpty
                            ? Image.network(widget.product.imageUrl, fit: BoxFit.cover)
                            : const Icon(Icons.add_a_photo, size: 50, color: Colors.grey)),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text('Tap karke image change karo', style: TextStyle(color: Colors.grey, fontSize: 12)),

              SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Product Name', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Naam likho' : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Price likho' : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Category likho' : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Description', border: OutlineInputBorder()),
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _stockController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Stock', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Stock likho' : null,
              ),
              SizedBox(height: 15),

              SwitchListTile(
                title: const Text('Featured Product?'),
                value: _featured,
                activeColor: AppColors.primary,
                onChanged: (val) {
                  setState(() {
                    _featured = val;
                  });
                },
              ),

              SizedBox(height: 20),

              productProvider.isUpdating
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      title: 'Update Product',
                      onPressed: _handleUpdate,
                      width: double.infinity,
                      height: ScreenSize.height * 0.06,
                      borderRadius: 10,
                    ),
            ],
          ),
        ),
      ),
    );
  }
}