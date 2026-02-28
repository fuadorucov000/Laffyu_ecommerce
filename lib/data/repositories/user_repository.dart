
import '../model/user_response.dart';

abstract class UserRepository  {
   Future<AuthResponse> getUsers(int page);
}