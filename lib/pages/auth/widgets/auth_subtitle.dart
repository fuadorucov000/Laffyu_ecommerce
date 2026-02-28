import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuthSubtitle extends StatelessWidget {
  const AuthSubtitle({super.key, required this.subtitle});
  final String subtitle;
  @override
  Widget build(BuildContext context) {
    return Text(
      subtitle,
      style: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12.sp,
        color: const Color(0xFF223263),
      ),
    );
  }
}
