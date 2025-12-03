import 'package:flutter/material.dart';
import '../model/question.dart';
import 'widget/button.dart';

class QuizPage extends StatelessWidget {
  final Question question;
  final void Function(String) onAnswerSelected;
  final int currentIndex;
  final int totalQuestions;

  const QuizPage({
    super.key,
    required this.question,
    required this.onAnswerSelected,
    required this.currentIndex,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Question ${currentIndex + 1} of $totalQuestions',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              question.question,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            ...question.choices.map((choice) {
              return Padding(
                padding: const EdgeInsets.all(20.0),
                child: QuizButton(
                  text: choice,
                  onPressed: () => onAnswerSelected(choice),
                ),
              );
            })
          ],
        ),
      ),
    );
  }
}
