import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/cubits/category/home_cubit.dart';
import 'package:laffyu_app/pages/home/widgets/bottom_bar.dart';
import 'package:laffyu_app/pages/home/widgets/foto_indugator.dart';
import 'package:laffyu_app/pages/home/widgets/home_category.dart';
import 'package:laffyu_app/pages/home/widgets/home_foto.dart';
import 'package:laffyu_app/pages/home/widgets/home_second_foto.dart';
import 'package:laffyu_app/pages/home/widgets/product_gridview.dart';
import 'package:laffyu_app/pages/home/widgets/product_listview.dart';
import 'package:laffyu_app/pages/home/widgets/search_buttons.dart';
import 'package:laffyu_app/pages/home/widgets/texts_buttons.dart';
import 'package:laffyu_app/pages/offer_screen.dart';

class HomePage2 extends StatelessWidget {
  HomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..fetchcategorys(),
      child: Scaffold(
        backgroundColor: Color(Appcolors.whiteColor),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchButtons(),
                16.verticalSpace,
                HomeFoto(),
                16.verticalSpace,
                FotoIndugator(),
                16.verticalSpace,
                TextsButtons(text1: "Category", text2: "More Category"),
                12.verticalSpace,
                HomeCategory(),
                24.verticalSpace,
                GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (context) => OfferScreen(),
                        ),
                      );
                    },
                    child:
                        TextsButtons(text1: "Flash Sale", text2: "See More")),
                12.verticalSpace,
                ProductListview(),
                24.verticalSpace,
                TextsButtons(text1: "Mega Sale", text2: "See More"),
                12.verticalSpace,
                ProductListview(),
                9.verticalSpace,
                HomeSecondFoto(),
                24.verticalSpace,
                ProductGridview()
              ],
            )),
          ),
        ),
        bottomNavigationBar: BottomBar(),
      ),
    );
  }
}
