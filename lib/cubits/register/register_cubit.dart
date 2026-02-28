import 'package:bloc/bloc.dart';
import 'package:laffyu_app/data/services/register_services.dart';
import 'package:meta/meta.dart';

import '../../data/model/register_request.dart';

part 'register_state.dart';
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit() : super(RegisterInitial());

  final RegisterServices _registerServices = RegisterServices();

  Future<void> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    emit(RegisterLoading());

    try {
      final request = RegisterResponse(
        fullName: username,
        email: email,
        password: password,
      );

      final success = await _registerServices.register(request);

      if (success) {
        emit(RegisterSuccess());
      } else {
        emit(RegisterError("Qeydiyyat uğursuz oldu"));
      }
    } catch (e) {
      emit(RegisterError(e.toString()));
    }
  }
}
