import 'package:flutter/material.dart';

import '../theme/app_color.dart';
import '../widgets/primary_button.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const Spacer(),
              const Text('🤔', style: TextStyle(fontSize: 72)),
              const Text('Flutter Quiz',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.text)),
              const Spacer(),
              PrimaryButton('Start quiz', onPressed: () => Navigator.pushNamed(context, '/quiz')),
            ],
          ),
        ),
      ),
    );
  }
}
