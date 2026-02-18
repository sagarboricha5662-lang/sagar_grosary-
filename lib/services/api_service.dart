import 'package:dio/dio.dart';
import '../models/product.dart';
import '../models/category.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  Future<List<Product>> fetchProducts({int limit = 20, int skip = 0}) async {
    try {
      final response = await _dio.get(
        '/products',
        queryParameters: {'limit': limit, 'skip': skip},
      );
      final data = ProductResponse.fromJson(response.data);
      return data.products;
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<List<Category>> fetchCategories() async {
    try {
      final response = await _dio.get('/products/categories');
      // The API returns a list of objects now: [{slug: 'beauty', name: 'Beauty', url: '...'}, ...]
      // It used to return list of strings, but DummyJSON updated.
      // We should check the type to be safe, or just assume the new object format.
      // Let's print data to be sure during dev, but for now assume object list based on recent docs,
      // OR handle both.

      if (response.data is List) {
        final list = response.data as List;
        if (list.isNotEmpty && list.first is String) {
          return list.map((e) => Category.fromString(e.toString())).toList();
        } else {
          return list.map((e) => Category.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await _dio.get(
        '/products/search',
        queryParameters: {'q': query},
      );
      final data = ProductResponse.fromJson(response.data);
      return data.products;
    } catch (e) {
      throw Exception('Failed to search products: $e');
    }
  }

  Future<List<Product>> fetchProductsByCategory(String categorySlug) async {
    try {
      final response = await _dio.get('/products/category/$categorySlug');
      final data = ProductResponse.fromJson(response.data);
      return data.products;
    } catch (e) {
      throw Exception('Failed to load products by category: $e');
    }
  }

  Future<Product> fetchProductDetails(int id) async {
    try {
      final response = await _dio.get('/products/$id');
      return Product.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to load product details: $e');
    }
  }
}
