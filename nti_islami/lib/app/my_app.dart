import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nti_islami/core/routing/router_generation_config.dart';

class NtiIslami extends StatelessWidget {
  const NtiIslami({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          routerConfig: RouterGenerationConfig.router,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}