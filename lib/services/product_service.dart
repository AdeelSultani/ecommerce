import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io';
import '../utils/constants.dart';
import '../models/product_model.dart';

class ProductService {

  Future<List<ProductModel>> getAllProducts() async {
    final url = Uri.parse('${AppConstants.baseUrl}/products');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List productsJson = data['products'];
      return productsJson.map((p) => ProductModel.fromJson(p)).toList();
    } else {
      throw Exception('Products load nahi ho saki');
    }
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
    final url = Uri.parse('${AppConstants.baseUrl}/products');

    var request = http.MultipartRequest('POST', url);

    request.headers['Authorization'] = 'Bearer $token';

    request.fields['name'] = name;
    request.fields['price'] = price;
    request.fields['category'] = category;
    request.fields['description'] = description;
    request.fields['stock'] = stock;
    request.fields['featured'] = featured.toString();

    request.files.add(
      await http.MultipartFile.fromPath('image', imageFile.path),
    );

    var streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 201) {
      return true;
    } else {
      print('Error: ${response.body}');
      return false;
    }
  }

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
  final url = Uri.parse('${AppConstants.baseUrl}/products/$productId');

  var request = http.MultipartRequest('PUT', url);

  request.headers['Authorization'] = 'Bearer $token';

  request.fields['name'] = name;
  request.fields['price'] = price;
  request.fields['category'] = category;
  request.fields['description'] = description;
  request.fields['stock'] = stock;
  request.fields['featured'] = featured.toString();

 
  if (imageFile != null) {
    request.files.add(
      await http.MultipartFile.fromPath('image', imageFile.path),
    );
  }

  var streamedResponse = await request.send();
  final response = await http.Response.fromStream(streamedResponse);

  if (response.statusCode == 200) {
    return true;
  } else {
    print('Update Error: ${response.body}');
    return false;
  }
}


Future<bool> deleteProduct(String productId, String token) async {
  final url = Uri.parse('${AppConstants.baseUrl}/products/$productId');

  final response = await http.delete(
    url,
    headers: {'Authorization': 'Bearer $token'},
  );

  return response.statusCode == 200;
}


Future<List<ProductModel>> getFeaturedProducts() async {
  final url = Uri.parse('${AppConstants.baseUrl}/products/featured');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final List productsJson = data['products'];
    return productsJson.map((p) => ProductModel.fromJson(p)).toList();
  } else {
    throw Exception('Featured products load nahi ho saki');
  }
}
}