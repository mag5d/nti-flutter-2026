import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/features/hadethScreen/data/hadith_model.dart';
import 'package:nti_islami/features/souraDetailsScreen/presentation/widgets/corner_ornament.dart';

class HadithDetailsScreen extends StatelessWidget {
  final HadithModel hadith;

  const HadithDetailsScreen({super.key, required this.hadith});

  static const Color _screenBgColor = Color(0xff202020);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _screenBgColor,
      appBar: AppBar(
        backgroundColor: _screenBgColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            }
          },
          icon: Icon(
            Icons.arrow_back,
            color: AppColors.primaryColor,
            size: 24.w,
          ),
        ),
        title: Text(
          'Hadith ${hadith.number}',
          style: TextStyle(
            fontSize: AppFonts.s20,
            fontFamily: AppFonts.fontFamily,
            fontWeight: AppFonts.w700,
            color: AppColors.primaryColor,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const CornerOrnament(),
                Expanded(
                  child: Text(
                    hadith.title,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.headlineSura,
                  ),
                ),
                const CornerOrnament(flipHorizontal: true),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 12.h),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Text(
                  hadith.content,
                  textAlign: TextAlign.center,
                  style: AppTextStyle.textForHatih.copyWith(height: 1.8),
                ),
              ),
            ),
          ),
          Image.asset(
            AppConstants.mosque02,
            width: double.infinity,
            fit: BoxFit.fitWidth,
          ),
        ],
      ),
    );
  }
}
