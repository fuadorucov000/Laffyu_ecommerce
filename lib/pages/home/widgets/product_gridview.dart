import 'package:flutter/material.dart';
import 'package:laffyu_app/contants/widgets/product_item.dart';
import 'package:laffyu_app/data/model/listview_model.dart';

class ProductGridview extends StatelessWidget {
  const ProductGridview({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 141 / 238,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return ProductItem(
          image: p.image,
          title: p.name,
          price: p.price,
        );
      },
    );
  }
}
final List<ListviewModel> products = [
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

