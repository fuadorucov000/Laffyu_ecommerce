import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laffyu_app/contants/appcolors.dart';

import '../../../cubits/category/home_cubit.dart';

class HomeCategory extends StatelessWidget {
  const HomeCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading || state is HomeInitial) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is HomeError) {
          return Center(child: Text(state.message));
        }

        if (state is HomeSuccsess) {
          final categories = state.categories;

          return SizedBox(
            height: 120.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              itemCount: categories.length,
              separatorBuilder: (context, index) => 16.horizontalSpace,
              itemBuilder: (context, index) {
                final item = categories[index];
                return Column(
                  children: [
                    Container(
                      height: 70.r,
                      width: 70.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: Color(Appcolors.black200Color)),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          "assets/svg/dress.svg",
                          height: 24.r,
                          width: 24.r,
                        ),
                      ),
                    ),
                    4.verticalSpace,
                    Text(
                      item.name,
                      style: TextStyle(fontSize: 12.sp),
                    )
                  ],
                );
              },
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
