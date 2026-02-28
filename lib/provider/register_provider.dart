// import 'package:flutter/material.dart';
// import '../data/model/register_request.dart';
// import '../data/services/auth_service.dart';


// class AuthProvider extends ChangeNotifier {
//   final AuthService _authService = AuthService();

//   bool isLoading = false;
//   String? errorMessage;

//   Future<Object> register({
//     required String fullName,
//     required String email,
//     required String password,
//   }) async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();

//     try {
//       final request = RegisterRequest(
//         fullName: fullName,
//         email: email,
//         password: password,
//       );

//       final result = await _authService.register(request);

//       isLoading = false;
//       notifyListeners();
//       return result;
//     } catch (e) {
//       isLoading = false;
//       errorMessage = "Qeydiyyat zamanı xəta baş verdi";
//       notifyListeners();
//       return false;
//     }
//   }
// }
