import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeFoto extends StatelessWidget {
  HomeFoto({super.key});
  final PageController _pageController = PageController();

  final List<String> images = [
    "assets/png/home.png",
    "assets/png/home.png",
    "assets/png/home.png",
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210.h,
      child: PageView.builder(
        controller: _pageController,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [
                Image.asset(
                  images[index],
                  width: double.infinity,
                  height: 206.h,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  left: 24,
                  top: 32,
                  child: Text(
                    "Super Flash Sale\n50% Off",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 6,
                          color: Colors.black.withOpacity(0.6),
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
