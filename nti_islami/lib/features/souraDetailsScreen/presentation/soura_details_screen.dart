import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/features/quran/data/sura_model.dart';
import 'package:nti_islami/features/souraDetailsScreen/presentation/widgets/corner_ornament.dart';

class SouraDetailsScreen extends StatefulWidget {
  final int suraIndex;

  const SouraDetailsScreen({super.key, this.suraIndex = 0});

  @override
  State<SouraDetailsScreen> createState() => _SouraDetailsScreenState();
}

class _SouraDetailsScreenState extends State<SouraDetailsScreen> {
  static const Color _screenBgColor = Color(0xff202020);

  late final SuraModel _sura;
  List<String> _verses = [];
  bool _isLoading = true;
  int? _selectedVerseIndex;

  @override
  void initState() {
    super.initState();
    final safeIndex =
        widget.suraIndex.clamp(0, SuraModel.allSuras.length - 1);
    _sura = SuraModel.allSuras[safeIndex];
    _loadSuraVerses();
  }

  Future<void> _loadSuraVerses() async {
    final content = await rootBundle.loadString(_sura.assetPath);
    final lines = content
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();

    if (!mounted) return;
    setState(() {
      _verses = lines;
      _isLoading = false;
    });
  }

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
          _sura.englishName,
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
                    _sura.arabicName,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.headlineSura,
                  ),
                ),
                const CornerOrnament(flipHorizontal: true),
              ],
            ),
          ),
          SizedBox(height: 8.h),
          Expanded(
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 8.h,
                    ),
                    itemCount: _verses.length,
                    separatorBuilder: (_, _) => SizedBox(height: 8.h),
                    itemBuilder: (context, index) {
                      final isSelected = _selectedVerseIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedVerseIndex = isSelected ? null : index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryColor
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 1,
                            ),
                          ),
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: Text(
                              '[${index + 1}] ${_verses[index]}',
                              textAlign: TextAlign.center,
                              style: AppTextStyle.souraDetailsScreenText
                                  .copyWith(
                                color: isSelected
                                    ? _screenBgColor
                                    : AppColors.primaryColor,
                                height: 1.65,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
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
