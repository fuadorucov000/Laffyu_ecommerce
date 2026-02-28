import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocConsumer, ReadContext;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/widgets/global_button.dart';
import 'package:laffyu_app/cubits/register/login_cubit.dart';
import 'package:laffyu_app/pages/home/home_page_2.dart';
import 'package:laffyu_app/pages/login/widgets/login_divider_or.dart';
import 'package:laffyu_app/pages/login/widgets/login_email_input.dart';
import 'package:laffyu_app/pages/auth/widgets/auth_logo.dart';
import 'package:laffyu_app/pages/login/widgets/login_facebook_button.dart';
import 'package:laffyu_app/pages/login/widgets/login_forgot_password_button.dart';
import 'package:laffyu_app/pages/login/widgets/login_google_button.dart';
import 'package:laffyu_app/pages/login/widgets/login_password_input.dart';
import 'package:laffyu_app/pages/auth/widgets/auth_subtitle.dart';
import 'package:laffyu_app/pages/auth/widgets/auth_title.dart';
import 'package:laffyu_app/pages/login/widgets/login_register_button.dart';
import 'package:laffyu_app/pages/register/register.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  112.verticalSpace,
                  AuthLogo(),
                  16.verticalSpace,
                  AuthTitle(
                    title: "Welcome to lafyuu",
                  ),
                  8.verticalSpace,
                  AuthSubtitle(
                    subtitle: 'Sign in to continue',
                  ),
                  28.verticalSpace,
                  LoginEmailInput(controller: _emailController),
                  8.verticalSpace,
                  LoginPasswordInput(controller: _passwordController),
                  16.verticalSpace,
                  BlocConsumer<LoginCubit, LoginState>(
                    listener: (context, state) {
                      if (state is LoginSuccess) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => HomePage2(),
                          ),
                        );
                      } else if (state is LoginError) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                  builder: (context, state) {
  if (state is LoginLoading) {
    return const CircularProgressIndicator();
  }

  return GlobalButton(
    subtitle: "Sign In",
    onTap: () {
      if (_formKey.currentState!.validate()) {
        context.read<LoginCubit>().loginUser(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      }
    },
  );
},

                  ),
                  21.verticalSpace,
                  LoginDividerOr(),
                  16.verticalSpace,
                  LoginGoogleButton(),
                  16.verticalSpace,
                  LoginFacebookButton(),
                  16.verticalSpace,
                  LoginForgotPasswordButton(),
                  8.verticalSpace,
                  LoginRegisterButton(
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => Register(),
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
