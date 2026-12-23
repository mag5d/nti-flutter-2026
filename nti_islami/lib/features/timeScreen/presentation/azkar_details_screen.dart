import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/features/souraDetailsScreen/presentation/widgets/corner_ornament.dart';
import 'package:nti_islami/features/timeScreen/data/azkar_model.dart';

class AzkarDetailsScreen extends StatefulWidget {
  final AzkarCategory category;

  const AzkarDetailsScreen({super.key, required this.category});

  @override
  State<AzkarDetailsScreen> createState() => _AzkarDetailsScreenState();
}

class _AzkarDetailsScreenState extends State<AzkarDetailsScreen> {
  static const Color _screenBgColor = Color(0xff202020);

  List<AzkarItem> _items = [];
  List<int> _remaining = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAzkar();
  }

  Future<void> _loadAzkar() async {
    final loaded = await widget.category.loadItems();
    if (!mounted) return;
    setState(() {
      _items = loaded;
      _remaining = loaded.map((item) => item.count).toList();
      _isLoading = false;
    });
  }

  void _decrement(int index) {
    if (_remaining[index] <= 0) return;
    setState(() {
      _remaining[index]--;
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
          widget.category.englishTitle,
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
            padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 6.h),
            child: Row(
              children: [
                const CornerOrnament(size: 72),
                Expanded(
                  child: Text(
                    widget.category.arabicTitle,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.headlineSura,
                  ),
                ),
                const CornerOrnament(flipHorizontal: true, size: 72),
              ],
            ),
          ),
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
                    itemCount: _items.length,
                    separatorBuilder: (_, _) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      final item = _items[index];
                      final remaining = _remaining[index];
                      final isDone = remaining == 0;

                      return GestureDetector(
                        onTap: () => _decrement(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: isDone
                                ? AppColors.primaryColor.withValues(alpha: 0.14)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(18.r),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: isDone ? 1.5 : 1,
                            ),
                          ),
                          child: Column(
                            children: [
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  item.content,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.souraDetailsScreenText
                                      .copyWith(height: 1.7),
                                ),
                              ),
                              if (item.description.isNotEmpty) ...[
                                SizedBox(height: 10.h),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(
                                    item.description,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: AppFonts.s14,
                                      fontFamily: AppFonts.fontFamily,
                                      fontWeight: AppFonts.w700,
                                      color: AppColors.whiteColor
                                          .withValues(alpha: 0.72),
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                              SizedBox(height: 12.h),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 20.w,
                                  vertical: 6.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(30.r),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (isDone)
                                      const Icon(
                                        Icons.check_rounded,
                                        color: _screenBgColor,
                                        size: 18,
                                      )
                                    else
                                      Text(
                                        '$remaining / ${item.count}',
                                        style: TextStyle(
                                          fontSize: AppFonts.s14,
                                          fontFamily: AppFonts.fontFamily,
                                          fontWeight: AppFonts.w700,
                                          color: _screenBgColor,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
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
