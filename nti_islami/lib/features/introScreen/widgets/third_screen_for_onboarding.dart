import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/text_in_app.dart';


class ThirdScreenForOnboarding extends StatelessWidget {
  const ThirdScreenForOnboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return  SafeArea(
  child: Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    child: Column(
      children: [
        Expanded(
          child: Column(
            children: [
              Image.asset(AppConstants.islamiImg, height: 171.h),
              SizedBox(height: 50.5.h),
              Expanded(
                child: Image.asset(AppConstants.welcome, fit: BoxFit.contain),
              ),
              SizedBox(height: 50.5.h),
              Text(
                TextInApp.readingtheQuran,
                style: AppTextStyle.headlineForOnboarfingPage,
              ),
              SizedBox(height: 50.5.h),
              Text(
                TextInApp.readingtheQuranDescription,
                style: AppTextStyle.headlineForOnboarfingPageDescription,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    ),
  ),
);
  }
}