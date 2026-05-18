import 'dart:convert';
import 'package:mini_catalog_app/models/product_model.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String apiUrl = 'https://wantapi.com/products.php';

  static Future<List<ProductModel>> getProducts() async {
    try {
      // Web API'den ürünleri çekme
      final response = await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        // JSON'u decode etme
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

        // 'data' array'ını alma
        final List<dynamic> jsonList = jsonResponse['data'] ?? [];

        // JSON'u ProductModel object'lerine çevirme
        return jsonList.map((json) => ProductModel.fromJson(json)).toList();
      } else {
        throw Exception("Failed to load products. Status code: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error loading products: $e");
    }
  }
}