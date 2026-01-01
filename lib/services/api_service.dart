import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:shoplix/models/product_model.dart';

class ApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  Future<List<Product>> fetchProducts({int page = 1}) async {
    final response = await http.get(
      Uri.parse('$baseUrl/products?limit=10&page=$page'),
    );
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}
