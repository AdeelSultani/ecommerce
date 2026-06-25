import 'dart:io';
import 'package:ecommerce/app_theme.dart';
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/provider/product_provider.dart';
import 'package:ecommerce/utils/app_font_sizes.dart';
import 'package:ecommerce/utils/screen_size.dart';
import 'package:ecommerce/widgets/custombutton.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _categoryController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _stockController = TextEditingController();
  bool _featured = false;

  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  // ✅ Gallery ya Camera choose karne ka dialog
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

  void _handleAddProduct() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('first image select')),
      );
      return;
    }

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final productProvider = Provider.of<ProductProvider>(context, listen: false);

    final success = await productProvider.addProduct(
      name: _nameController.text.trim(),
      price: _priceController.text.trim(),
      category: _categoryController.text.trim(),
      description: _descriptionController.text.trim(),
      stock: _stockController.text.trim(),
      featured: _featured,
      imageFile: _selectedImage!,
      token: authProvider.token ?? '',
    );

    if (!mounted) return;

    if (success) {
      Navigator.pop(context); 
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product add ')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Product not add')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Add Product')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(ScreenSize.width * 0.04),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
             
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
                  child: _selectedImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.file(_selectedImage!, fit: BoxFit.cover),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo, size: ScreenSize.width * 0.1, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('Image select ', style: TextStyle(fontSize: AppFontSize.bodySmall)),
                          ],
                        ),
                ),
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Product Name', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Enter Naam' : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Price', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Price' : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(labelText: 'Category', border: OutlineInputBorder()),
                validator: (value) => value == null || value.isEmpty ? 'Category' : null,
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
                validator: (value) => value == null || value.isEmpty ? 'Stock' : null,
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

              productProvider.isAdding
                  ? const CircularProgressIndicator()
                  : CustomButton(
                      title: 'Add Product',
                      onPressed: _handleAddProduct,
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