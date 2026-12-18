import 'package:flutter/material.dart';
import '../models/quiz_result.dart';
import '../theme/app_color.dart';
import '../widgets/primary_button.dart';
import '../widgets/score_ring.dart';
import '../widgets/stat_box.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final r = ModalRoute.of(context)!.settings.arguments as QuizResult;
    final time = '${r.seconds ~/ 60}:${(r.seconds % 60).toString().padLeft(2, '0')}';
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(22),
          children: [
            const Text('🏆', textAlign: TextAlign.center, style: TextStyle(fontSize: 68)),
            Text(r.score * 2 >= r.total ? 'Great job, Mag5d!' : 'Keep trying, Mag5d!',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.text)),
            const SizedBox(height: 14),
            const Text('You finished the Flutter Quiz',
                textAlign: TextAlign.center, style: TextStyle(color: AppColors.secondary)),
            const SizedBox(height: 20),
            ScoreRing(score: r.score, total: r.total),
            const SizedBox(height: 20),
            Row(
              children: [
                StatBox('✅', '${r.score}', 'Correct', AppColors.correct),
                const SizedBox(width: 12),
                StatBox('❌', '${r.total - r.score}', 'Wrong', AppColors.wrong),
                const SizedBox(width: 12),
                StatBox('⏱️', time, 'Time', AppColors.primary),
              ],
            ),
            const SizedBox(height: 60),
            PrimaryButton('Play again',
                onPressed: () => Navigator.pushReplacementNamed(context, '/quiz')),
            const SizedBox(height: 16),
            PrimaryButton('Back to home',
                outlined: true,
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst)),
          ],
        ),
      ),
    );
  }
}
