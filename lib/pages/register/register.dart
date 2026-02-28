import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/widgets/global_button.dart';
import 'package:laffyu_app/cubits/register/register_cubit.dart';
import 'package:laffyu_app/pages/auth/widgets/auth_logo.dart';
import 'package:laffyu_app/pages/auth/widgets/auth_subtitle.dart';
import 'package:laffyu_app/pages/auth/widgets/auth_title.dart';
import 'package:laffyu_app/pages/login/login_page.dart';
import 'package:laffyu_app/pages/register/widgets/register_email_input.dart';
import 'package:laffyu_app/pages/register/widgets/register_name.dart';
import 'package:laffyu_app/pages/register/widgets/register_password_again_input.dart';
import 'package:laffyu_app/pages/register/widgets/register_password_input.dart';
import 'package:laffyu_app/pages/register/widgets/register_text_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordAgainController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _passwordAgainController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _handleRegister() async {
    if (_nameController.text.trim().isEmpty) {
      _showError('Zəhmət olmasa adınızı daxil edin');
      return;
    }

    if (_emailController.text.trim().isEmpty) {
      _showError('Zəhmət olmasa email daxil edin');
      return;
    }

    if (_passwordController.text.isEmpty) {
      _showError('Zəhmət olmasa şifrə daxil edin');
      return;
    }

    if (_passwordController.text != _passwordAgainController.text) {
      _showError('Şifrələr uyğun gəlmir');
      return;
    }

    if (_passwordController.text.length < 6) {
      _showError('Şifrə ən azı 6 simvol olmalıdır');
      return;
    }

    context.read<RegisterCubit>().registerUser(
          username: _nameController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return 
         Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  112.verticalSpace,
                  AuthLogo(),
                  16.verticalSpace,
                  AuthTitle(title: "Let's Get Started"),
                  8.verticalSpace,
                  AuthSubtitle(subtitle: 'Create a new account'),
                  28.verticalSpace,
                  RegisterName(controller: _nameController),
                  8.verticalSpace,
                  RegisterEmailInput(controller: _emailController),
                  8.verticalSpace,
                  RegisterPasswordInput(controller: _passwordController),
                  8.verticalSpace,
                  RegisterPasswordAgainInput(
                    controller: _passwordAgainController,
                  ),
                  16.verticalSpace,
                  BlocConsumer<RegisterCubit, RegisterState>(
                    listener: (context, state) {
                      if (state is RegisterSuccess) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute<void>(
                            builder: (context) => LoginPage(),
                          ),
                        );
                      } else if (state is RegisterError) {
                        _showError(state.message);
                      }
                    },
                    builder: (context, state) {
                      return GlobalButton(
                                            subtitle: "Sign Up",
                                            onTap: _handleRegister,
                                          );
                    },
                  ),
                  24.verticalSpace,
                  RegisterTextButton(),
                ],
              ),
            ),
          ),
        );
      

  }}