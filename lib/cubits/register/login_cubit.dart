import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:laffyu_app/data/model/login_model.dart';
import 'package:laffyu_app/data/services/login_services.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(): super(LoginInitial());

  final LoginServices _loginServices = LoginServices();
  Future<void> loginUser({
    required String email,
    required String password,
  }) async {

    emit(LoginLoading());

    try {
      final request = LoginModel(
        email: email,
        password: password,
      );

      final success = await _loginServices.login(request);

      if (success) {
        emit(LoginSuccess());
      } else {
        emit(LoginError("Login failed"));
      }
    } catch (e) {
      emit(LoginError(e.toString()));
  }
  }
}
