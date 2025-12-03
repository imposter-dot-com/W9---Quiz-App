import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'ui/quiz_app.dart';

void main() {
  final questions = getQuestions();
  runApp(QuizApp(questions: questions));
}
