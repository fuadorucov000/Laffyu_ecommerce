import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/register_request.dart';

class RegisterServices {
  static const _baseUrl = "https://lafyuu.pythonanywhere.com";

  Future<bool> register(RegisterResponse request) async {
    final url = Uri.parse("$_baseUrl/users/register");

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return true;
      }
    } catch (e) {
      throw Exception('Failed to register user: $e');
    }
    return false;
  }
}
