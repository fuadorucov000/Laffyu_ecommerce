import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/pages/login/widgets/login_divider.dart';

class LoginDividerOr extends StatelessWidget {
  const LoginDividerOr({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        LoginDivider(),
        24.horizontalSpace,
        Text(
          "OR",
          style: TextStyle(
            color: Color(Appcolors.textColor),
            fontSize: 14.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        24.horizontalSpace,
        LoginDivider(),
      ],
    );
  }
}
