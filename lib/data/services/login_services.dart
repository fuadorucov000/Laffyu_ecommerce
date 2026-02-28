
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:laffyu_app/data/model/login_model.dart';

class LoginServices {
  static const _baseUrl = 'https://lafyuu.pythonanywhere.com';

  Future<bool> login(LoginModel request) async {
    final url = Uri.parse('$_baseUrl/users/login');

    try {
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );
print(response.body);
print(response.statusCode);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return true;
      }
    } catch (e) {
      throw Exception('Failed to login user: $e');
    }
    return false;
  }
  
}