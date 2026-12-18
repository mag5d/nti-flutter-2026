



import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';

class OptionTile extends StatelessWidget {
  const OptionTile({super.key, required this.letter, required this.text,
      required this.isCorrect, required this.isWrong, required this.onTap});

  final String letter, text;
  final bool isCorrect, isWrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isCorrect ? AppColors.correct : isWrong ? AppColors.wrong : null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: color?.withValues(alpha: 0.1) ?? Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color ?? AppColors.track, width: 1.5),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.background,
              child: Text(letter,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 15, color: AppColors.text))),
            if (color != null) Icon(isCorrect ? Icons.check : Icons.close, color: color, size: 20),
          ],
        ),
      ),
    );
  }
}
