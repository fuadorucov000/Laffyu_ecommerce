import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class LoginFacebookButton extends StatelessWidget {
  const LoginFacebookButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 57.h,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Color(Appcolors.whiteColor),
          borderRadius: BorderRadius.circular(5.r),
          border: Border.all(
            color: Color(Appcolors.black200Color),
          )),
      child: Row(
        children: [
          SvgPicture.asset(
            "assets/svg/Facebook.svg",
            width: 16.r,
            height: 16.r,
          ),
          80.horizontalSpace,
          Text(
            "Login with facebook",
            style: TextStyle(
              color: Color(Appcolors.textColor),
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
            ),
          )
        ],
      ),
    );
  }
}
