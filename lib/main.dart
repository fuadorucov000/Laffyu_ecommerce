import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/cubits/category/home_cubit.dart';
import 'package:laffyu_app/cubits/register/login_cubit.dart' show LoginCubit;
import 'package:laffyu_app/cubits/register/register_cubit.dart';
import 'package:laffyu_app/pages/login/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => RegisterCubit(),
            ),
            BlocProvider(
              create: (_) => LoginCubit(),
            ),
            BlocProvider(
              create: (_) => HomeCubit()..fetchcategorys(),
            ),
          ],
          child: MaterialApp(
            title: 'Laffyu App',
            debugShowCheckedModeBanner: false,
            home: child,
          ),
        );
      },
      child: LoginPage(),
    );
  }
}
