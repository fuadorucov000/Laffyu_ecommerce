import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/pages/register/favorite_product.dart';
import 'package:laffyu_app/pages/register/register.dart';

class SearchButtons extends StatelessWidget {
  const SearchButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 6,
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search Product',
              hintStyle: TextStyle(
                color: Color(Appcolors.textColor),
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: Color(Appcolors.primaryColor),
                size: 14.r,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFEBF0FF)),
                borderRadius: BorderRadius.all(
                  Radius.circular(5),
                ),
              ),
            ),
          ),
        ),
        4.horizontalSpace,
        IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (context) => FavoriteProduct(),
              ),
            );
          },
          icon: Icon(Icons.favorite_border_outlined,
              color: Color(Appcolors.textColor)),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.notifications_active_outlined,
              color: Color(Appcolors.textColor)),
        ),
      ],
    );
  }
}
