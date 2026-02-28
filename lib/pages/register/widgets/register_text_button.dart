import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class RegisterTextButton extends StatelessWidget {
  const RegisterTextButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "have an account?",
          style: TextStyle(
            color: const Color(Appcolors.textColor),
            fontWeight: FontWeight.w700,
            fontSize: 12.sp,
          ),
        ),
        3.horizontalSpace,
        Text(
          " Sign In",
          style: TextStyle(
            color: const Color(0xFF40BFFF),
            fontWeight: FontWeight.w700,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}
