
import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';
import 'package:food_app/screens/home_screen.dart';


class EtfahAPP extends StatelessWidget {
  const EtfahAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Etfah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      ),
      home: const HomeScreen(),
    );
  }
}