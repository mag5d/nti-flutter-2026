import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_colors.dart';


class IndicatorCustomWidget extends StatelessWidget {
  const IndicatorCustomWidget({super.key, required this.active});
  final bool active;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
    duration: Duration(milliseconds: 250),
    width:active?18.w : 7.w,
    height: 7.h,
    decoration: BoxDecoration(
      color:active? AppColors.primaryColor:AppColors.indicatorColor,
      borderRadius: BorderRadius.circular(100.r)
    ),


    );
  }
}