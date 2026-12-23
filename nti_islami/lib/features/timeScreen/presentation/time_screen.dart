import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/routing/app_route.dart';
import 'package:nti_islami/features/timeScreen/data/azkar_model.dart';

class _PrayerTimeItem {
  final String name;
  final String time;
  final String period;

  const _PrayerTimeItem({
    required this.name,
    required this.time,
    required this.period,
  });
}

class TimeScreen extends StatefulWidget {
  const TimeScreen({super.key});

  @override
  State<TimeScreen> createState() => _TimeScreenState();
}

class _TimeScreenState extends State<TimeScreen> {
  static const List<_PrayerTimeItem> _prayerTimes = [
    _PrayerTimeItem(name: 'Fajr', time: '04:04', period: 'AM'),
    _PrayerTimeItem(name: 'Sunrise', time: '05:54', period: 'AM'),
    _PrayerTimeItem(name: 'Dhuhr', time: '01:01', period: 'PM'),
    _PrayerTimeItem(name: 'ASR', time: '04:38', period: 'PM'),
    _PrayerTimeItem(name: 'Maghrib', time: '07:57', period: 'PM'),
    _PrayerTimeItem(name: 'Isha', time: '09:16', period: 'PM'),
  ];

  late final PageController _prayerController;
  int _activePrayerIndex = 3; // ASR
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _prayerController = PageController(
      initialPage: _activePrayerIndex,
      viewportFraction: 0.29,
    );
  }

  @override
  void dispose() {
    _prayerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: _buildPrayTimeCard(),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(left: 20.w, right: 20.w, top: 20.h, bottom: 12.h),
            child: Text(
              'Azkar',
              style: TextStyle(
                fontSize: AppFonts.s16,
                fontFamily: AppFonts.fontFamily,
                fontWeight: AppFonts.w700,
                color: AppColors.whiteColor,
              ),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.h,
              childAspectRatio: 0.78,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final category = AzkarCategory.categories[index];
                return _AzkarGridCard(
                  category: category,
                  onTap: () {
                    context.push(
                      AppRoute.azkarDetailsScreen,
                      extra: category,
                    );
                  },
                );
              },
              childCount: AzkarCategory.categories.length,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPrayTimeCard() {
    const darkInk = Color(0xff202020);
    const mutedInk = Color(0xff5E4C31);

    return Container(
      height: 300.h,
      decoration: BoxDecoration(
        color: const Color(0xff856B3F),
        borderRadius: BorderRadius.circular(40.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: CustomPaint(
        painter: _PrayTimeCardPainter(),
        child: Column(
          children: [
            // Header: Gregorian | Pray Time / Tuesday | Hijri
            Padding(
              padding: EdgeInsets.fromLTRB(22.w, 14.h, 22.w, 10.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: 78.w,
                    child: Text(
                      '16 Jul,\n2024',
                      style: TextStyle(
                        fontSize: AppFonts.s16,
                        fontFamily: AppFonts.fontFamily,
                        fontWeight: AppFonts.w700,
                        color: AppColors.whiteColor,
                        height: 1.35,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        'Pray Time',
                        style: TextStyle(
                          fontSize: AppFonts.s20,
                          fontFamily: AppFonts.fontFamily,
                          fontWeight: AppFonts.w700,
                          color: mutedInk,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Tuesday',
                        style: TextStyle(
                          fontSize: AppFonts.s20,
                          fontFamily: AppFonts.fontFamily,
                          fontWeight: AppFonts.w700,
                          color: darkInk,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: 78.w,
                    child: Text(
                      '09 Muh,\n1446',
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontSize: AppFonts.s16,
                        fontFamily: AppFonts.fontFamily,
                        fontWeight: AppFonts.w700,
                        color: AppColors.whiteColor,
                        height: 1.35,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            // Horizontal prayer times carousel
            Expanded(
              child: PageView.builder(
                controller: _prayerController,
                itemCount: _prayerTimes.length,
                onPageChanged: (index) {
                  setState(() {
                    _activePrayerIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  final item = _prayerTimes[index];
                  final isActive = index == _activePrayerIndex;
                  return AnimatedScale(
                    scale: isActive ? 1.0 : 0.86,
                    duration: const Duration(milliseconds: 200),
                    child: GestureDetector(
                      onTap: () {
                        _prayerController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOut,
                        );
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: 4.w,
                          vertical: isActive ? 4.h : 12.h,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: isActive
                                ? const [Color(0xff202020), Color(0xffB19768)]
                                : [
                                    const Color(0xff202020).withValues(alpha: 0.72),
                                    const Color(0xff8D764E).withValues(alpha: 0.90),
                                  ],
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 10.h,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              item.name,
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: isActive ? 16.sp : 14.sp,
                                fontFamily: AppFonts.fontFamily,
                                fontWeight: AppFonts.w700,
                                color: AppColors.whiteColor,
                              ),
                            ),
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                item.time,
                                style: AppTextStyle.timeScreenText.copyWith(
                                  fontSize: isActive ? 28.sp : 22.sp,
                                ),
                              ),
                            ),
                            Text(
                              item.period,
                              style: TextStyle(
                                fontSize: isActive ? 16.sp : 14.sp,
                                fontFamily: AppFonts.fontFamily,
                                fontWeight: AppFonts.w700,
                                color: AppColors.whiteColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            // Next Pray footer + Mute icon
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 6.h, 16.w, 12.h),
              child: Row(
                children: [
                  SizedBox(width: 40.w),
                  Expanded(
                    child: Center(
                      child: RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: AppFonts.s16,
                            fontFamily: AppFonts.fontFamily,
                            fontWeight: AppFonts.w700,
                          ),
                          children: [
                            TextSpan(
                              text: 'Next Pray - ',
                              style: TextStyle(
                                color: darkInk.withValues(alpha: 0.72),
                              ),
                            ),
                            const TextSpan(
                              text: '02:32',
                              style: TextStyle(color: darkInk),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 40.w,
                    height: 36.h,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        setState(() {
                          _isMuted = !_isMuted;
                        });
                      },
                      icon: Icon(
                        _isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                        color: darkInk,
                        size: 24.w,
                      ),
                    ),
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

class _PrayTimeCardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final goldPaint = Paint()..color = AppColors.primaryColor;

    // Gold main body with curved notch raising the center header arch
    final path = Path()
      ..moveTo(0, h * 0.25)
      ..lineTo(w * 0.16, h * 0.25)
      ..quadraticBezierTo(w * 0.24, h * 0.25, w * 0.27, h * 0.14)
      ..quadraticBezierTo(w * 0.30, 0, w * 0.38, 0)
      ..lineTo(w * 0.62, 0)
      ..quadraticBezierTo(w * 0.70, 0, w * 0.73, h * 0.14)
      ..quadraticBezierTo(w * 0.76, h * 0.25, w * 0.84, h * 0.25)
      ..lineTo(w, h * 0.25)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();

    canvas.drawPath(path, goldPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _AzkarGridCard extends StatelessWidget {
  final AzkarCategory category;
  final VoidCallback onTap;

  const _AzkarGridCard({
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xff202020),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: AppColors.primaryColor, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
          child: Column(
            children: [
              Expanded(
                child: Image.asset(
                  category.imagePath,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                category.englishTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: AppFonts.s18,
                  fontFamily: AppFonts.fontFamily,
                  fontWeight: AppFonts.w700,
                  color: AppColors.whiteColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
