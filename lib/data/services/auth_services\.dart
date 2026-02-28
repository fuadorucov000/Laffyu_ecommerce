import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/register_request.dart';

class AuthService {
  static const String _baseUrl =
      "https://lafyuu.pythonanywhere.com";

  Future<bool> register(RegisterRequest request) async {
    final url = Uri.parse("$_baseUrl/users/register");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return true;
    } else {
      throw Exception(response.body);
    }
  }
}
