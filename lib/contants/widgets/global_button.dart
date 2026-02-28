import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class GlobalButton extends StatelessWidget {
  const GlobalButton({super.key, this.onTap, required this.subtitle});

  final void Function()? onTap;
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 57.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(Appcolors.primaryColor),
          borderRadius: BorderRadius.circular(5.r),
        ),
        child: Center(
          child: Text(
            subtitle,
            style: TextStyle(
              color: Color(Appcolors.whiteColor),
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
