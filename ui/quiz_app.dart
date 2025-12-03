import 'package:flutter/material.dart';
import '../model/player.dart';
import '../model/answer.dart';
import '../model/question.dart';
import '../model/quiz.dart';
import 'start_page.dart';
import 'quiz_page.dart';
import 'result_page.dart';

enum Screen { start, quiz, result }

class QuizApp extends StatefulWidget {
  final List<Question> questions;

  const QuizApp({super.key, required this.questions});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  Screen currentScreen = Screen.start;

  late Quiz quiz;
  late Player player;
  int currentQuestionIndex = 0;

  void _startQuiz(String playerName) {
    player = Player(name: playerName);
    quiz = Quiz(questions: widget.questions);
    setState(() {
      currentQuestionIndex = 0;
      currentScreen = Screen.quiz;
    });
  }

  void _answerQuestion(String choice) {
    quiz.submitAnswer(
      Answer(
        answerChoice: choice,
        player: player,
        questionId: quiz.questions[currentQuestionIndex].id,
      ),
    );

    setState(() {
      if (currentQuestionIndex < quiz.questions.length - 1) {
        currentQuestionIndex++;
      } else {
        currentScreen = Screen.result;
      }
    });
  }

  void _restartQuiz() {
    setState(() {
      currentScreen = Screen.start;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    switch (currentScreen) {
      case Screen.start:
        body = StartPage(onStart: _startQuiz);
        break;

      case Screen.quiz:
        body = QuizPage(
          question: quiz.questions[currentQuestionIndex],
          onAnswerSelected: _answerQuestion,
          currentIndex: currentQuestionIndex,
          totalQuestions: quiz.questions.length,
        );
        break;

      case Screen.result:
        body = ResultPage(
          totalCorrect: quiz.totalCorrectAnswer,
          totalQuestions: quiz.questions.length,
          onRestart: _restartQuiz,
        );
        break;
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Quiz App'),
        backgroundColor: Colors.pink[300],),
        body: body,
      ),
    );
  }
}
