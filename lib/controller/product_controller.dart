import 'package:shoplix/models/product_model.dart';
import 'package:shoplix/services/api_service.dart';

class ProductController {
  final ApiService _apiService = ApiService();

  Future<List<Product>> getProducts({int page = 1}) async {
    try {
      return await _apiService.fetchProducts(page: page);
    } catch (e) {
      
      return [];
    }
  }
}
