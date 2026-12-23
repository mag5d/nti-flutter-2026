

import 'package:go_router/go_router.dart';
import 'package:nti_islami/core/routing/app_route.dart';
import 'package:nti_islami/features/hadethScreen/data/hadith_model.dart';
import 'package:nti_islami/features/hadethScreen/presentation/hadeth_screen.dart';
import 'package:nti_islami/features/hadethScreen/presentation/hadith_details_screen.dart';
import 'package:nti_islami/features/introScreen/presentation/intro_screen.dart';
import 'package:nti_islami/features/navigation/presentation/home_screen.dart';
import 'package:nti_islami/features/radioScreen/presentation/radio_screen.dart';
import 'package:nti_islami/features/sebhaScreen/presentation/sebha_screen.dart';
import 'package:nti_islami/features/souraDetailsScreen/presentation/soura_details_screen.dart';
import 'package:nti_islami/features/timeScreen/data/azkar_model.dart';
import 'package:nti_islami/features/timeScreen/presentation/azkar_details_screen.dart';
import 'package:nti_islami/features/timeScreen/presentation/time_screen.dart';

class RouterGenerationConfig {
  static GoRouter router = GoRouter(
    initialLocation: AppRoute.introScreen,
    routes: [
      GoRoute(
        path: AppRoute.introScreen,
        builder: (context, state) => const IntroScreen(),
      ),
      GoRoute(
        path: AppRoute.homeScreen,
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        path: AppRoute.souraDetailsScreen,
        builder: (context, state) {
          final suraIndex = state.extra is int ? state.extra as int : 0;
          return SouraDetailsScreen(suraIndex: suraIndex);
        },
      ),
      GoRoute(
        path: AppRoute.hadethScreen,
        builder: (context, state) => const HadethScreen(),
      ),
      GoRoute(
        path: AppRoute.hadithDetailsScreen,
        builder: (context, state) {
          final hadith = state.extra is HadithModel
              ? state.extra as HadithModel
              : const HadithModel(number: 1, title: '', content: '');
          return HadithDetailsScreen(hadith: hadith);
        },
      ),
      GoRoute(
        path: AppRoute.radioScreen,
        builder: (context, state) => const RadioScreen(),
      ),
      GoRoute(
        path: AppRoute.timeScreen,
        builder: (context, state) => const TimeScreen(),
      ),
      GoRoute(
        path: AppRoute.azkarDetailsScreen,
        builder: (context, state) {
          final category = state.extra is AzkarCategory
              ? state.extra as AzkarCategory
              : AzkarCategory.categories.first;
          return AzkarDetailsScreen(category: category);
        },
      ),
      GoRoute(
        path: AppRoute.sebhaScreen,
        builder: (context, state) => const SebhaScreen(),
      ),
    ],
  );
}
