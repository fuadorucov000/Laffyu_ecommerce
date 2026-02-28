import 'package:flutter/material.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/contants/widgets/custom_appbar.dart';
import 'package:laffyu_app/pages/home/widgets/product_gridview.dart';

class FavoriteProduct extends StatelessWidget {
  const FavoriteProduct({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(Appcolors.whiteColor),
      appBar: CustomAppBar(title: "Favorite Product",
       isSeen: false),
      body: SafeArea(
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProductGridview()
                    ]))),
      ),
    );
  }
}
