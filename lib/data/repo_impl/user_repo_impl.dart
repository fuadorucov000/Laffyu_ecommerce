import 'package:laffyu_app/data/services/user_service.dart';

import '../model/user_response.dart';
import '../repositories/user_repository.dart';

class UserRepoImpl implements UserRepository {
  final UserServic userService = UserServic();


  @override
  Future<AuthResponse> getUsers(int page) async {
    return await userService.getUsers(page);
  }
}
