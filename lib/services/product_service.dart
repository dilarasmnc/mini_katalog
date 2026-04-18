import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const String _apiUrl = 'https://wantapi.com/products.php';

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse(_apiUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonBody = jsonDecode(response.body) as Map<String, dynamic>;

      if (jsonBody['status'] != 'success') {
        throw Exception('API başarısız döndü: ${jsonBody['status']}');
      }

      final List<dynamic> data = jsonBody['data'] as List<dynamic>;
      return data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
    } else {
      throw Exception('HTTP Hatası: ${response.statusCode}');
    }
  }
}