import 'package:flutter/material.dart';

import '../theme/app_color.dart';


class QuizTopBar extends StatelessWidget {
  const QuizTopBar({super.key, required this.seconds, required this.onClose});

  final int seconds;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton.filled(
          style: IconButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.text),
          onPressed: onClose,
          icon: const Icon(Icons.close),
        ),
        const Text('Flutter Quiz',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.text)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
          child: Text('⏱ 0:${seconds.toString().padLeft(2, '0')}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}
