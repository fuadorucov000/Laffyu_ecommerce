import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/pages/register/register.dart' show Register;

class LoginRegisterButton extends StatelessWidget {
  const LoginRegisterButton({super.key, this.onTap});
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don’t have an account?",
          style: TextStyle(
            color: Color(Appcolors.textColor),
            fontSize: 12.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        3.horizontalSpace,
        GestureDetector(
          onTap:onTap,
          child: Text(
            "Register",
            style: TextStyle(
              color: Color(Appcolors.primaryColor),
              fontSize: 12.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
