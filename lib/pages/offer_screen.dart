import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/contants/widgets/custom_appbar.dart';
import 'package:laffyu_app/pages/home/widgets/home_foto.dart';
import 'package:laffyu_app/pages/home/widgets/product_gridview.dart';

class OfferScreen extends StatelessWidget {
  const OfferScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color(Appcolors.whiteColor),
      appBar: CustomAppBar(title: 'Super Flash Sale', isSeen: true),
      body: SafeArea( 
        child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(color: Color(Appcolors.black200Color),),
                      24.verticalSpace,
                  HomeFoto(),
                  16.verticalSpace,
                  ProductGridview(),
                ]))),
      ),
    );
  }
}
