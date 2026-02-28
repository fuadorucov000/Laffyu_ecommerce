import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/widgets/product_item.dart';
import 'package:laffyu_app/data/model/listview_model.dart';

class ProductListview extends StatelessWidget {
  ProductListview({super.key});

  final List<ListviewModel> categories = [
    ListviewModel(
      image: "assets/png/hand_bag.png",
      name: "FS - QUILTED MAXI CROS...",
      price: "\$299.43",
    ),
    ListviewModel(
      image: "assets/png/shoes.png",
      name: "Modern Bag",
      price: "\$199",
    ),
    ListviewModel(
      image: "assets/png/hand_bag.png",
      name: "Dress Model",
      price: "\$149",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240.h,
      child: ListView.separated(
        separatorBuilder: (context, index) => 16.horizontalSpace,
        scrollDirection: Axis.horizontal,
        physics: BouncingScrollPhysics(),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          return ProductItem(
            image: item.image,
            title: item.name,
            price: item.price,
          );
        },
      ),
    );
  }
}
