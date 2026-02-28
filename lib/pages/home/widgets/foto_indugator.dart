import 'package:flutter/material.dart';
import 'package:laffyu_app/contants/appcolors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class FotoIndugator extends StatelessWidget {
 FotoIndugator({ super.key });
  final PageController _pageController = PageController();
  final List<String> images = [
    "assets/png/home.png",
    "assets/png/home.png",
    "assets/png/home.png",
  ];

   @override
   Widget build(BuildContext context) {
       return Center(
      child: SmoothPageIndicator(
        controller: _pageController,
        count: images.length,
        effect: ExpandingDotsEffect(
          activeDotColor: Color(Appcolors.primaryColor),
          dotColor: Colors.grey.shade300,
          dotHeight: 6,
          dotWidth: 6,
          expansionFactor: 3,
          spacing: 4,
        ),
      ),
    );
  }
}

