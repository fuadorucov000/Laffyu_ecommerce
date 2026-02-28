import 'dart:convert'; 
import 'package:http/http.dart' as http;
import 'package:laffyu_app/data/model/categories_model.dart';

class CategoryServices {
  final String _baseUrl = 'https://lafyuu.pythonanywhere.com';

  Future<List<Category>> getCategories() async {
    final url = Uri.parse('$_baseUrl/products/categories/');
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        
        return data.map((item) => Category.fromJson(item)).toList();
      } else {
        throw Exception('Sunucu hatası: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Kategoriler yüklenirken hata oluştu: $e');
    }
  }
}