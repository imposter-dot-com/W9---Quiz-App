import 'package:flutter/material.dart';
import 'widget/button.dart';

class ResultPage extends StatelessWidget {
  final int totalCorrect;
  final int totalQuestions;
  final VoidCallback onRestart;

  const ResultPage({
    super.key,
    required this.totalCorrect,
    required this.totalQuestions,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'You got $totalCorrect / $totalQuestions correct!',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          QuizButton(
            text: 'Restart Quiz',
            onPressed: onRestart,
          ),
        ],
      ),
    );
  }
}
