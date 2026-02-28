import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';

class TextsButtons extends StatelessWidget {
  const TextsButtons({super.key, required this.text1, required this.text2});
final String text1;
final String text2;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text( text1,
            style: TextStyle(
              color: Colors.black,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            )),
        Text(text2,
            style: TextStyle(
              color: Color(Appcolors.primaryColor),
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            )),
      ],
    );
  }
}
