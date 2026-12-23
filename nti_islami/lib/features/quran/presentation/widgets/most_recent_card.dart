import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/features/quran/data/sura_model.dart';

class MostRecentCard extends StatelessWidget {
  final SuraModel sura;
  final VoidCallback onTap;

  const MostRecentCard({
    super.key,
    required this.sura,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryColor,
      borderRadius: BorderRadius.circular(20.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 283.w,
          height: 150.h,
          child: Padding(
            padding: EdgeInsets.only(left: 17.w, top: 12.h, bottom: 12.h, right: 6.w),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            sura.englishName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.mostRecentlySuras,
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            sura.arabicName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: AppFonts.s24,
                              fontFamily: AppFonts.fontFamily,
                              fontWeight: AppFonts.w700,
                              color: AppColors.secondColor,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '${sura.versesCount} Verses',
                        style: AppTextStyle.versesNumber,
                      ),
                    ],
                  ),
                ),
                Image.asset(
                  AppConstants.quranSura,
                  width: 132.w,
                  height: 126.h,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
