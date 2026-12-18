

import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';


class BottomNav extends StatelessWidget {
  const BottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: const SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text('🏠', style: TextStyle(fontSize: 20)),
              Text('🔍', style: TextStyle(fontSize: 20)),
              Icon(Icons.favorite_border, color: AppColors.secondary),
              Text('👤', style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
