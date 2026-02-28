import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:laffyu_app/contants/widgets/custom_appbar.dart';
import 'package:laffyu_app/contants/widgets/product_item.dart';
import 'package:laffyu_app/data/model/listview_model.dart';
import 'package:laffyu_app/pages/home/widgets/foto_indugator.dart';
import 'package:laffyu_app/provider/favorite_provier.dart';
import 'package:laffyu_app/provider/size_selection_provider.dart';
import 'package:provider/provider.dart';

class ProductDetalies extends StatefulWidget {
  ProductDetalies({super.key});

  @override
  State<ProductDetalies> createState() => _ProductDetaliesState();
}

class _ProductDetaliesState extends State<ProductDetalies> {
  final List<Color> colors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.orange,
  ];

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
    return Scaffold(
      backgroundColor: Color(Appcolors.whiteColor),
      appBar: CustomAppBar(title: ' Nike Air Max 270 Rea...', isSeen: true),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Divider(color: Color(Appcolors.black200Color)),
          Image.asset(
            "assets/png/shoes_detail.png",
            width: double.infinity,
            height: 240,
            fit: BoxFit.cover,
          ),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    16.verticalSpace,
                    FotoIndugator(),
                    16.verticalSpace,
                    Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              "Nike Air Zoom Pegasus 36 Miami",
                              style: TextStyle(
                                color: Color(Appcolors.naturalDark),
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<FavoriteProvider>().toggleFavorite();
                            },
                            icon: Icon(
                              context.watch<FavoriteProvider>().isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color:
                                  context.watch<FavoriteProvider>().isFavorite
                                      ? Colors.red
                                      : Colors.grey,
                            ),
                          )
                        ]),
                    SizedBox(height: 12),
                    RatingBar.builder(
                      initialRating: 3,
                      minRating: 1,
                      direction: Axis.horizontal,
                      allowHalfRating: true,
                      itemCount: 5,
                      itemSize: 16,
                      itemPadding: EdgeInsets.symmetric(horizontal: 2.0),
                      itemBuilder: (context, _) => Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),
                      onRatingUpdate: (rating) {
                        print("Selected rating: $rating");
                      },
                    ),
                    16.verticalSpace,
                    Text(
                      "\$299,43",
                      style: TextStyle(
                        color: Color(Appcolors.primaryColor),
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    24.verticalSpace,
                    Text(
                      "Select Size",
                      style: TextStyle(
                        color: Color(Appcolors.naturalDark),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    16.verticalSpace,
                    SizedBox(
                      height: 50,
                      child: ListView.separated(
                          itemCount: 5,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (context, index) =>
                              16.horizontalSpace,
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                context.read<SizeSelectionProvider>().selectSize(index);
                                    
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: context
                                              .watch<SizeSelectionProvider>()
                                              .selectedIndex ==
                                          index
                                      ? Color(Appcolors.primaryColor)
                                      : Color(Appcolors.black200Color),),
                                  borderRadius: BorderRadius.circular(66.r),
                                ),
                                height: 48.r,
                                width: 48.r,
                                child: Center(
                                  child: Text(
                                    (6 + index / 2).toString(),
                                    style: TextStyle(
                                      color: Color(Appcolors.naturalDark),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                    ),
                    24.verticalSpace,
                    Text(
                      "Select Size",
                      style: TextStyle(
                        color: Color(Appcolors.naturalDark),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    16.verticalSpace,
                    SizedBox(
                      height: 50,
                      child: ListView.separated(
                          itemCount: 5,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (context, index) =>
                              16.horizontalSpace,
                          itemBuilder: (context, index) {
                            return Container(
                              decoration: BoxDecoration(
                                color: colors[index],
                                borderRadius: BorderRadius.circular(66.r),
                              ),
                              height: 48.r,
                              width: 48.r,
                            );
                          }),
                    ),
                    40.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Review Product',
                          style: TextStyle(
                            color: Color(Appcolors.naturalDark),
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          'See All',
                          style: TextStyle(
                            color: Color(Appcolors.primaryColor),
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                    16.verticalSpace,
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundImage: AssetImage(
                              "assets/png/avatar.png",
                            ),
                          ),
                          12.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Angela Lee",
                                style: TextStyle(
                                  color: Color(Appcolors.naturalDark),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 4),
                              RatingBar.builder(
                                initialRating: 4,
                                minRating: 1,
                                direction: Axis.horizontal,
                                allowHalfRating: true,
                                itemCount: 5,
                                itemSize: 12,
                                itemPadding:
                                    EdgeInsets.symmetric(horizontal: 1.0),
                                itemBuilder: (context, _) => Icon(
                                  Icons.star,
                                  color: Colors.amber,
                                ),
                                onRatingUpdate: (rating) {
                                  print("Selected rating: $rating");
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    16.verticalSpace,
                    Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                      "Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "
                      "Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.",
                      style: TextStyle(
                        color: Color(Appcolors.textColor),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    40.verticalSpace,
                    SizedBox(
                      height: 72,
                      child: ListView.separated(
                          separatorBuilder: (context, index) =>
                              16.horizontalSpace,
                          itemCount: 4,
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            return Container(
                              height: 72.r,
                              width: 72.w,
                              decoration: BoxDecoration(
                                color: Color(Appcolors.black200Color),
                                borderRadius: BorderRadius.circular(5.r),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Image.asset(
                                  "assets/png/shoes.png",
                                  width: 16.r,
                                  height: 16.r,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          }),
                    ),
                    16.verticalSpace,
                    Text('December 12, 2023',
                        style: TextStyle(
                          color: Color(Appcolors.textColor),
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        )),
                    23.verticalSpace,
                    Text( 'You Might Also Like',
                        style: TextStyle(
                          color: Color(Appcolors.naturalDark),
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        )),
                        12.verticalSpace,
                         SizedBox(
                        height: 240,
                        child:ListView.separated(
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
                         ) ,
                         20.verticalSpace,]),
      )])),
        ),
      );
  
  }
}
