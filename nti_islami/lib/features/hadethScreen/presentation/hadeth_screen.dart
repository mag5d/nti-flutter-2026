import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_constants.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/routing/app_route.dart';
import 'package:nti_islami/features/hadethScreen/data/hadith_model.dart';
import 'package:nti_islami/features/souraDetailsScreen/presentation/widgets/corner_ornament.dart';

class HadethScreen extends StatefulWidget {
  const HadethScreen({super.key});

  @override
  State<HadethScreen> createState() => _HadethScreenState();
}

class _HadethScreenState extends State<HadethScreen> {
  final TextEditingController _searchController = TextEditingController();
  late final PageController _pageController;

  List<HadithModel> _allHadiths = [];
  bool _isLoading = true;
  String _searchQuery = '';
  double _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.80);
    _pageController.addListener(() {
      if (mounted && _pageController.hasClients) {
        setState(() {
          _currentPage = _pageController.page ?? 0;
        });
      }
    });
    _loadHadiths();
  }

  Future<void> _loadHadiths() async {
    final loaded = await HadithModel.loadAllHadiths();
    if (!mounted) return;
    setState(() {
      _allHadiths = loaded;
      _isLoading = false;
    });
  }

  List<HadithModel> get _filteredHadiths {
    if (_searchQuery.trim().isEmpty) return _allHadiths;
    return _allHadiths
        .where((hadith) => hadith.matchesQuery(_searchQuery))
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredHadiths;
    final isSearching = _searchQuery.trim().isNotEmpty;

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: TextField(
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
                _currentPage = 0;
              });
              if (_pageController.hasClients) {
                _pageController.jumpToPage(0);
              }
            },
            cursorColor: AppColors.primaryColor,
            style: AppTextStyle.hintTextForSearchBar,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xff202020).withValues(alpha: 0.7),
              hintText: 'Hadith Name',
              hintStyle: AppTextStyle.hintTextForSearchBar.copyWith(
                color: const Color(0xffFEFFE8).withValues(alpha: 0.85),
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 14.h,
              ),
              prefixIcon: Padding(
                padding: EdgeInsets.all(14.w),
                child: SvgPicture.asset(
                  'assets/icons/ic_hadeth.svg',
                  width: 24.w,
                  height: 24.w,
                  colorFilter: ColorFilter.mode(
                    AppColors.primaryColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              suffixIcon: isSearching
                  ? IconButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                          _currentPage = 0;
                        });
                        if (_pageController.hasClients) {
                          _pageController.jumpToPage(0);
                        }
                      },
                      icon: Icon(
                        Icons.close_rounded,
                        color: AppColors.primaryColor,
                        size: 20.w,
                      ),
                    )
                  : null,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: AppColors.primaryColor, width: 1),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide:
                    BorderSide(color: AppColors.primaryColor, width: 1.5),
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        Expanded(
          child: _isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryColor,
                  ),
                )
              : filtered.isEmpty
                  ? Center(
                      child: Text(
                        'No hadith found',
                        style: TextStyle(
                          color: AppColors.whiteColor.withValues(alpha: 0.7),
                          fontFamily: AppFonts.fontFamily,
                          fontWeight: AppFonts.w700,
                          fontSize: AppFonts.s18,
                        ),
                      ),
                    )
                  : Padding(
                      padding: EdgeInsets.only(bottom: 18.h),
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final delta = (_currentPage - index).abs();
                          final scale = (1 - (delta * 0.08)).clamp(0.90, 1.0);
                          final hadith = filtered[index];

                          return Transform.scale(
                            scale: scale,
                            child: _HadithCarouselCard(
                              hadith: hadith,
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                context.push(
                                  AppRoute.hadithDetailsScreen,
                                  extra: hadith,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
        ),
      ],
    );
  }
}

class _HadithCarouselCard extends StatelessWidget {
  final HadithModel hadith;
  final VoidCallback onTap;

  const _HadithCarouselCard({
    required this.hadith,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final darkInk = const Color(0xff202020);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(20.r),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Watermark illustration centered in card
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 50.h),
                child: Opacity(
                  opacity: 0.14,
                  child: Image.asset(
                    AppConstants.hadithCardBackGround,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            // Mosque silhouette at bottom of card
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Opacity(
                opacity: 0.35,
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(darkInk, BlendMode.srcIn),
                  child: Image.asset(
                    AppConstants.mosque02,
                    width: double.infinity,
                    fit: BoxFit.fitWidth,
                  ),
                ),
              ),
            ),
            // Card content
            Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10.w, right: 10.w, top: 10.h),
                  child: Row(
                    children: [
                      CornerOrnament(color: darkInk, size: 68),
                      Expanded(
                        child: Text(
                          hadith.title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: AppFonts.s20,
                            fontFamily: AppFonts.fontFamily,
                            fontWeight: AppFonts.w700,
                            color: darkInk,
                          ),
                        ),
                      ),
                      CornerOrnament(
                        color: darkInk,
                        flipHorizontal: true,
                        size: 68,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 6.h, 20.w, 26.h),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        hadith.content,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.fade,
                        style: TextStyle(
                          fontSize: AppFonts.s16,
                          fontFamily: AppFonts.fontFamily,
                          fontWeight: AppFonts.w700,
                          color: darkInk,
                          height: 1.65,
                        ),
                      ),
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
