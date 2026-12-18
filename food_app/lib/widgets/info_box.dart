import 'package:flutter/material.dart';
import 'package:food_app/app_color.dart';


class InfoBox extends StatelessWidget {
  const InfoBox(this.emoji, this.label, {super.key});

  final String emoji, label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          Text(label, style: const TextStyle(fontSize: 13, color: AppColors.text)),
        ],
      ),
    );
  }
}
