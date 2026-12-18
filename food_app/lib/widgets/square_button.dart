import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';


class SquareButton extends StatelessWidget {
  const SquareButton({super.key, required this.icon, required this.onTap, this.color = AppColors.text});

  final IconData icon;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: IconButton(onPressed: onTap, icon: Icon(icon, color: color, size: 20)),
    );
  }
}