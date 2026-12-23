import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/text_in_app.dart';


class SecondScreenForOnboarding extends StatelessWidget {
  const SecondScreenForOnboarding({super.key});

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
                  Image.asset(AppConstants.islamiImg, height: 171.h),
                  SizedBox(height: 69.h),
                  Expanded(
                    child: Image.asset(AppConstants.kabba, fit: BoxFit.contain),
                  ),
                  SizedBox(height: 39.75.h),
                  Text(
                    TextInApp.welcomeToIslami,
                    style: AppTextStyle.headlineForOnboarfingPage,
                  ),
                  SizedBox(height: 39.75.h),
                  Text(
                    TextInApp.welcomeToIslamiDescription,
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
