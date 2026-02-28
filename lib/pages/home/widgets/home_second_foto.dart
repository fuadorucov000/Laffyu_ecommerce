import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSecondFoto extends StatelessWidget {
  const HomeSecondFoto({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Image.asset(
        "assets/png/home_foto.png",
        width: double.infinity,
        height: 206.h,
        fit: BoxFit.cover,
      ),
      Positioned(
        top: 48.h,
        left: 24.w,
        child: Text("Recomended\n Product",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
            )),
      ),
      Positioned(
        top: 136.h,
        left: 24.w,
        child: Text("We recommed the best for you",
            style: TextStyle(
              color: Colors.white,
              fontSize: 12.sp,
              fontWeight: FontWeight.w400,
            )),
      )
    ]);
  }
}
