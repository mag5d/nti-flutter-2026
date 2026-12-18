import 'package:flutter/material.dart';
import '../theme/app_color.dart';


class QuestionCard extends StatelessWidget {
  const QuestionCard(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.primaryLight]),
      ),
      child: Column(
        children: [
          const Text('🤔', style: TextStyle(fontSize: 36)),
          const SizedBox(height: 8),
          Text(text,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
}
