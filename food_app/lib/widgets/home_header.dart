import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';


class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hello, Mag5d 😘',
                  style: TextStyle(fontSize: 14, color: AppColors.secondary)),
              SizedBox(height: 4),
              Text('What will you cook today?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.text)),
            ],
          ),
        ),
        CircleAvatar(radius: 22, backgroundColor: AppColors.primary),
      ],
    );
  }
}