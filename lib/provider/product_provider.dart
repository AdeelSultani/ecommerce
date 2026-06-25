import 'dart:io';
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  List<ProductModel> _products = [];
  List<ProductModel> _featuredProducts = [];
  bool _isLoading = false;
  bool _isAdding = false;
  bool _isUpdating = false;
  String? _errorMessage;

  List<ProductModel> get products => _products;
  List<ProductModel> get featuredProducts => _featuredProducts;
  bool get isLoading => _isLoading;
  bool get isAdding => _isAdding;
  bool get isUpdating => _isUpdating;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _products = await _productService.getAllProducts();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  // ✅ Naya — featured products fetch karo
  Future<void> fetchFeaturedProducts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _featuredProducts = await _productService.getFeaturedProducts();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addProduct({
    required String name,
    required String price,
    required String category,
    required String description,
    required String stock,
    required bool featured,
    required File imageFile,
    required String token,
  }) async {
    _isAdding = true;
    notifyListeners();

    final success = await _productService.addProduct(
      name: name,
      price: price,
      category: category,
      description: description,
      stock: stock,
      featured: featured,
      imageFile: imageFile,
      token: token,
    );

    if (success) {
      await fetchProducts();
    }

    _isAdding = false;
    notifyListeners();
    return success;
  }

  // ✅ Naya — update product
  Future<bool> updateProduct({
    required String productId,
    required String name,
    required String price,
    required String category,
    required String description,
    required String stock,
    required bool featured,
    File? imageFile,
    required String token,
  }) async {
    _isUpdating = true;
    notifyListeners();

    final success = await _productService.updateProduct(
      productId: productId,
      name: name,
      price: price,
      category: category,
      description: description,
      stock: stock,
      featured: featured,
      imageFile: imageFile,
      token: token,
    );

    if (success) {
      await fetchProducts();
    }

    _isUpdating = false;
    notifyListeners();
    return success;
  }

  // ✅ Naya — delete product
  Future<bool> deleteProduct(String productId, String token) async {
    final success = await _productService.deleteProduct(productId, token);
    if (success) {
      _products.removeWhere((p) => p.id == productId);
      notifyListeners();
    }
    return success;
  }
}