import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/text_in_app.dart';

class FirstScreenForOnboarding extends StatelessWidget {
  const FirstScreenForOnboarding({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
  child: Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    child: Column(
      children: [
        Expanded(
          child: Column(
            children: [
              Image.asset(AppConstants.islamiImg, height: 151.h),
              SizedBox(height: 118.h),
              Expanded(
                child: Image.asset(AppConstants.frameImg, fit: BoxFit.contain),
              ),
              SizedBox(height: 117.13.h),
              Text(TextInApp.welcomeToIslmiApp,style: AppTextStyle.headlineForOnboarfingPage,),
            ],
          ),
        ),
      ],
    ),
  ),
);
  }
}