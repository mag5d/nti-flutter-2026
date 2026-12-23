import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/app_colors.dart';
import 'package:nti_islami/core/app_fonts.dart';
import 'package:nti_islami/core/app_text_style.dart';
import 'package:nti_islami/core/routing/app_route.dart';
import 'package:nti_islami/core/text_in_app.dart';
import 'package:nti_islami/features/quran/data/recent_suras_notifier.dart';
import 'package:nti_islami/features/quran/data/sura_model.dart';
import 'package:nti_islami/features/quran/presentation/widgets/most_recent_card.dart';
import 'package:nti_islami/features/quran/presentation/widgets/sura_list_item.dart';

class QuranView extends StatefulWidget {
  const QuranView({super.key});

  @override
  State<QuranView> createState() => _QuranViewState();
}

class _QuranViewState extends State<QuranView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  List<SuraModel> get _filteredSuras {
    if (_searchQuery.trim().isEmpty) {
      return SuraModel.allSuras;
    }
    return SuraModel.allSuras
        .where((sura) => sura.matchesQuery(_searchQuery))
        .toList();
  }

  void _openSura(SuraModel sura) {
    FocusScope.of(context).unfocus();
    RecentSurasNotifier.instance.addSura(sura.index);
    context.push(AppRoute.souraDetailsScreen, extra: sura.index);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSearching = _searchQuery.trim().isNotEmpty;
    final filteredSuras = _filteredSuras;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: TextField(
            controller: _searchController,
            onChanged: (value) {
              setState(() {
                _searchQuery = value;
              });
            },
            cursorColor: AppColors.primaryColor,
            style: AppTextStyle.hintTextForSearchBar,
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xff202020).withValues(alpha: 0.7),
              hintText: TextInApp.suraName,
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
                  'assets/icons/quran.svg',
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
                        });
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
                borderSide: BorderSide(color: AppColors.primaryColor, width: 1.5),
              ),
            ),
          ),
        ),
        SizedBox(height: 18.h),
        Expanded(
          child: CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              if (!isSearching) ...[
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20.w, bottom: 10.h),
                    child: Text(
                      TextInApp.mostRecently.trim(),
                      style: AppTextStyle.mostRecentlyStyle,
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 150.h,
                    child: ValueListenableBuilder<List<int>>(
                      valueListenable: RecentSurasNotifier.instance,
                      builder: (context, recentIndices, _) {
                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          itemCount: recentIndices.length,
                          separatorBuilder: (_, _) => SizedBox(width: 10.w),
                          itemBuilder: (context, index) {
                            final sura =
                                SuraModel.allSuras[recentIndices[index]];
                            return MostRecentCard(
                              sura: sura,
                              onTap: () => _openSura(sura),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 20.w,
                      top: 16.h,
                      bottom: 4.h,
                    ),
                    child: Text(
                      TextInApp.surasList,
                      style: AppTextStyle.surasList,
                    ),
                  ),
                ),
              ],
              if (filteredSuras.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Text(
                      'No sura found',
                      style: TextStyle(
                        color: AppColors.whiteColor.withValues(alpha: 0.7),
                        fontFamily: AppFonts.fontFamily,
                        fontWeight: AppFonts.w700,
                        fontSize: AppFonts.s18,
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  sliver: SliverList.separated(
                    itemCount: filteredSuras.length,
                    separatorBuilder: (_, _) => Divider(
                      color: AppColors.whiteColor.withValues(alpha: 0.6),
                      thickness: 1,
                      height: 1,
                      indent: 44.w,
                      endIndent: 44.w,
                    ),
                    itemBuilder: (context, index) {
                      final sura = filteredSuras[index];
                      return SuraListItem(
                        sura: sura,
                        onTap: () => _openSura(sura),
                      );
                    },
                  ),
                ),
              SliverToBoxAdapter(child: SizedBox(height: 16.h)),
            ],
          ),
        ),
      ],
    );
  }
}
