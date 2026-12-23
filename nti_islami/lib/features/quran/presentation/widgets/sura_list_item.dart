import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/features/quran/data/sura_model.dart';
import 'package:nti_islami/features/quran/presentation/widgets/sura_number_badge.dart';

class SuraListItem extends StatelessWidget {
  final SuraModel sura;
  final VoidCallback onTap;

  const SuraListItem({
    super.key,
    required this.sura,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          children: [
            SuraNumberBadge(number: sura.number),
            SizedBox(width: 24.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    sura.englishName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.surasName,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '${sura.versesCount} Verses',
                    style: AppTextStyle.versesNumberinSurasList,
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              sura.arabicName,
              style: AppTextStyle.surasName,
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}
