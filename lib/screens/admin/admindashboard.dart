
import 'package:ecommerce/provider/authprovider.dart';
import 'package:ecommerce/provider/product_provider.dart';
import 'package:ecommerce/screens/product/add_product_screen.dart';
import 'package:ecommerce/screens/product/edit_product_screen.dart';
import 'package:ecommerce/utils/screen_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  void initState() {
    super.initState();
  
    Future.microtask(() =>
        Provider.of<ProductProvider>(context, listen: false).fetchProducts());
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Admin Dashboard', style: TextStyle(fontSize: ScreenSize.width * 0.05)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
                 Navigator.pushNamed(context, '/addproduct');
        },
        child: const Icon(Icons.add),
      ),
      body: productProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : productProvider.errorMessage != null
              ? Center(child: Text(productProvider.errorMessage!))
              : RefreshIndicator(
                  onRefresh: () => productProvider.fetchProducts(),
                  child: ListView.builder(
                    itemCount: productProvider.products.length,
                    itemBuilder: (context, index) {
                      final product = productProvider.products[index];
                      return Card(
                        margin: EdgeInsets.symmetric(
                          horizontal: ScreenSize.width * 0.03,
                          vertical: ScreenSize.height * 0.01,
                        ),
                        child: ListTile(
  leading: product.imageUrl.isNotEmpty
      ? Image.network(
          product.imageUrl,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image),
        )
      : const Icon(Icons.image_not_supported),
  title: Text(product.name),
  subtitle: Text('Rs. ${product.price} | Stock: ${product.stock}'),
  trailing: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        icon: const Icon(Icons.edit, color: Colors.blue),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditProductScreen(product: product), 
            ),
          );
        },
      ),
      IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => _confirmDelete(context, product.id),
      ),
    ],
  ),
),
                      );
                    },
                  ),
                ),
    );
  }
  void _confirmDelete(BuildContext context, String productId) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Delete Product'),
      content: const Text('Are You sure you want to delete products?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () async {
            final authProvider = Provider.of<AuthProvider>(context, listen: false);
            final productProvider = Provider.of<ProductProvider>(context, listen: false);

            Navigator.pop(context);
            final success = await productProvider.deleteProduct(productId, authProvider.token ?? '');

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(success ? 'Product delete ' : 'Product not delete')),
            );
          },
          child: const Text('Delete', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  );
}
}