import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/pages/product_detail/product_detalies.dart';

import '../appcolors.dart';

class ProductItem extends StatelessWidget {
  const ProductItem(
      {super.key,
      required this.image,
      required this.title,
      required this.price});
  final String image;
  final String title;
  final String price;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        {
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (context) => ProductDetalies(),
            ),
          );
        }
      },
      child: Container(
        width: 141.w,
        height: 238.h,
        decoration: BoxDecoration(
          color: Color(Appcolors.whiteColor),
          borderRadius: BorderRadius.circular(5.r),
          border: Border.all(
            color: Color(Appcolors.black200Color),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                image,
                width: 109.r,
                height: 109.r,
                fit: BoxFit.cover,
              ),
              8.verticalSpace,
              Text(
                title,maxLines: 1,
                style: TextStyle(
                  color: const Color(0xFF000000),
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              8.verticalSpace,
              Text(
                price,
                style: TextStyle(
                  color: Color(Appcolors.primaryColor),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
              8.verticalSpace,
              Row(
                children: [
                  Text(
                    "\$ (534.24)",
                    style: TextStyle(
                      color: Color(Appcolors.textColor),
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  5.horizontalSpace,
                  Text(
                    "24% Off",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
