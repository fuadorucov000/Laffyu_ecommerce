import 'dart:convert';

import 'package:http/http.dart' show Response, get;

import '../model/user_response.dart';

class UserServic {
  final int limit = 10;

  Future<AuthResponse> getUsers(int page) async {
    final String endpoint =
        "https://randomuser.me/api/?page=$page&results=$limit"; 
    final Uri url = Uri.parse(endpoint);
    final Response response = await get(url);

    if (response.statusCode == 200) {
      final decodedData = jsonDecode(response.body);
      return AuthResponse.fromJson(decodedData);
    }

    throw Exception("Failed to load users. Status code: ${response.statusCode}");
  }
}
