import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/text_in_app.dart';
import 'package:nti_islami/features/introScreen/widgets/fifth_screen_for_onboarding.dart';
import 'package:nti_islami/features/introScreen/widgets/first_screen_for_onboarding.dart';
import 'package:nti_islami/features/introScreen/widgets/fourth_screen_for_onboarding.dart';
import 'package:nti_islami/features/introScreen/widgets/indicator_custom_widget.dart' show IndicatorCustomWidget;
import 'package:nti_islami/features/introScreen/widgets/second_screen_for_onboarding.dart';
import 'package:nti_islami/features/introScreen/widgets/third_screen_for_onboarding.dart';


class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  PageController controller = PageController();
  int index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondColor,
      body: SizedBox(
        width: .infinity,
        child: Column(
          crossAxisAlignment: .center,
          children: [
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (value) {
                  setState(() {
                    index = value;
                  });
                },
                children: [
                  FirstScreenForOnboarding(),
                  SecondScreenForOnboarding(),
                  ThirdScreenForOnboarding(),
                  FourthScreenForOnboarding(),
                  FifthScreenForOnboarding(),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility(
                  visible: index != 0,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      controller.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 12.h,
                      ),
                      child: Text(
                        TextInApp.backButton,
                        style: AppTextStyle.navigationsButtonsForOnboarding,
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    IndicatorCustomWidget(active: index == 0),
                    SizedBox(width: 5.w),
                    IndicatorCustomWidget(active: index == 1),
                    SizedBox(width: 5.w),
                    IndicatorCustomWidget(active: index == 2),
                    SizedBox(width: 5.w),
                    IndicatorCustomWidget(active: index == 3),
                    SizedBox(width: 5.w),
                    IndicatorCustomWidget(active: index == 4),
                  ],
                ),
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (index == 4) {
                      context.go('/homeScreen');
                    } else {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    child: Text(
                      index == 4
                          ? TextInApp.finishButton
                          : TextInApp.nextButton,
                      style: AppTextStyle.navigationsButtonsForOnboarding,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
