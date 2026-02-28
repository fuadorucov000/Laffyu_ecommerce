import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class LoginForgotPasswordButton extends StatelessWidget {
  const LoginForgotPasswordButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Forgot your password?",
      style: TextStyle(
        color: Color(Appcolors.primaryColor),
        fontSize: 12.sp,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
