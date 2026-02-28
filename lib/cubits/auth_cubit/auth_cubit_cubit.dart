// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:laffyu_app/cubits/auth_cubit/auth_cubit_state.dart';
// import 'package:laffyu_app/data/repositories/user_repository.dart';

// class AuthCubitCubit extends Cubit<UsersState> {
// 	AuthCubitCubit() : super(UsersLoading());
//   AuthCubitCubit(this.userRepository) : super(UsersInitial());
//   UserRepository userRepository;
//   int page = 1;


//   void getUsers() async {
//     try {
//       emit(UsersLoading());
//       final users = await userRepository.getUsers(1);
//       emit(UsersSuccess(users));
//     } catch (e) {
//       emit(UsersError(e.toString()));
//     }
//   } 
	
	
// }
