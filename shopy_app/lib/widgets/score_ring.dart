import 'package:flutter/material.dart';

import '../theme/app_color.dart';


class ScoreRing extends StatelessWidget {
  const ScoreRing({super.key, required this.score, required this.total});

  final int score, total;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox.square(
        dimension: 160,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CircularProgressIndicator(
              value: score / total,
              strokeWidth: 13,
              color: AppColors.primary,
              backgroundColor: AppColors.track,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$score/$total',
                    style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: AppColors.text)),
                Text('${(score * 100 / total).round()}%',
                    style: const TextStyle(fontSize: 13, color: AppColors.secondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
