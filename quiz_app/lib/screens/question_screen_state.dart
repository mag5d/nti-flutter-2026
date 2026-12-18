import 'package:flutter/material.dart';
import 'dart:async';
import '../data/quiz_data.dart';
import '../models/quiz_result.dart';
import '../theme/app_color.dart';
import '../widgets/option_tile.dart';
import '../widgets/primary_button.dart';
import '../widgets/questin_card.dart';
import '../widgets/quiz_top_bar.dart';
import 'question_screen.dart';

class QuestionScreenState extends State<QuestionScreen> {
  int index = 0, score = 0, left = 30, elapsed = 0;
  int? selected;
  late final Timer timer;

  bool get answered => selected != null || left == 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        elapsed++;
        if (!answered) left--;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  void choose(int i) {
    if (answered) return;
    setState(() {
      selected = i;
      if (i == QuizData.questions[index].answer) score++;
    });
  }

  void next() {
    if (index == QuizData.questions.length - 1) {
      timer.cancel();
      Navigator.pushReplacementNamed(context, '/result',
          arguments: QuizResult(score, QuizData.questions.length, elapsed));
      return;
    }
    setState(() {
      index++;
      selected = null;
      left = 30;
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = QuizData.questions[index];
    final total = QuizData.questions.length;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  children: [
                    QuizTopBar(seconds: left, onClose: () => Navigator.pop(context)),
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Question ${index + 1} of $total',
                            style: const TextStyle(color: AppColors.secondary)),
                        Text('Score: $score',
                            style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (index + 1) / total,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                      color: AppColors.primary,
                      backgroundColor: AppColors.track,
                    ),
                    const SizedBox(height: 22),
                    QuestionCard(question.text),
                    const SizedBox(height: 18),
                    for (var i = 0; i < question.options.length; i++)
                      OptionTile(
                        letter: 'ABCD'[i],
                        text: question.options[i],
                        isCorrect: answered && i == question.answer,
                        isWrong: i == selected && i != question.answer,
                        onTap: () => choose(i),
                      ),
                  ],
                ),
              ),
              PrimaryButton(
                index == total - 1 ? 'See result  →' : 'Next question  →',
                onPressed: answered ? next : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
