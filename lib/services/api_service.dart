import 'dart:convert';
import 'package:assignment/services/productmodel.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://api.restful-api.dev/objects";

  Future<List<ProductModel>> getAllProducts() async {
    final url = Uri.parse(baseUrl);

    final response = await http.get(url);

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body); // JSON array
      return jsonData.map((e) => ProductModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load products");
    }
  }
}
