import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/features/hadethScreen/presentation/hadeth_screen.dart';
import 'package:nti_islami/features/quran/presentation/quran_view.dart';
import 'package:nti_islami/features/radioScreen/presentation/radio_screen.dart';
import 'package:nti_islami/features/sebhaScreen/presentation/sebha_screen.dart';
import 'package:nti_islami/features/timeScreen/presentation/time_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    QuranView(),
    HadethScreen(),
    SebhaScreen(),
    RadioScreen(),
    TimeScreen(),
  ];

  final List<String> backGroundImages = const [
    AppConstants.quranBg,
    AppConstants.hadithBg,
    AppConstants.sebhaBg,
    AppConstants.radioBg,
    AppConstants.moreBg,
  ];

  Widget _buildNavIcon(String assetPath, {required bool isActive}) {
    final svgIcon = SvgPicture.asset(
      assetPath,
      width: 22.w,
      height: 22.w,
      colorFilter: ColorFilter.mode(
        isActive ? AppColors.whiteColor : AppColors.secondColor,
        BlendMode.srcIn,
      ),
    );

    if (!isActive) return svgIcon;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xff202020).withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(66.r),
      ),
      child: svgIcon,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(backGroundImages[currentIndex]),
        ),
      ),
      child: Scaffold(
        backgroundColor: const Color(0xff202020).withValues(alpha: 0.72),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColors.primaryColor,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          currentIndex: currentIndex,
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.secondColor,
          showSelectedLabels: true,
          showUnselectedLabels: false,
          selectedLabelStyle: TextStyle(
            fontSize: AppFonts.s12,
            fontFamily: AppFonts.fontFamily,
            fontWeight: AppFonts.w700,
          ),
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          items: [
            BottomNavigationBarItem(
              icon: _buildNavIcon('assets/icons/quran.svg', isActive: false),
              activeIcon:
                  _buildNavIcon('assets/icons/quran.svg', isActive: true),
              label: 'Quran',
            ),
            BottomNavigationBarItem(
              icon:
                  _buildNavIcon('assets/icons/ic_hadeth.svg', isActive: false),
              activeIcon:
                  _buildNavIcon('assets/icons/ic_hadeth.svg', isActive: true),
              label: 'Hadith',
            ),
            BottomNavigationBarItem(
              icon: _buildNavIcon('assets/icons/ic_sebha.svg', isActive: false),
              activeIcon:
                  _buildNavIcon('assets/icons/ic_sebha.svg', isActive: true),
              label: 'Sebha',
            ),
            BottomNavigationBarItem(
              icon: _buildNavIcon('assets/icons/ic_radio.svg', isActive: false),
              activeIcon:
                  _buildNavIcon('assets/icons/ic_radio.svg', isActive: true),
              label: 'Radio',
            ),
            BottomNavigationBarItem(
              icon: _buildNavIcon('assets/icons/ic_time.svg', isActive: false),
              activeIcon:
                  _buildNavIcon('assets/icons/ic_time.svg', isActive: true),
              label: 'Time',
            ),
          ],
        ),
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4.h, bottom: 10.h),
                child: Center(
                  child: Image.asset(
                    AppConstants.islamiImg,
                    width: 291.w,
                    height: 150.h,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              Expanded(child: pages[currentIndex]),
            ],
          ),
        ),
      ),
    );
  }
}
