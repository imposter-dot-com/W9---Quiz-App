import '../model/question.dart';

List<Question> getQuestions() {
  return [
    Question(
      question: 'What is 2 + 2?',
      choices: ['1', '2', '3', '4'],
      goodChoice: '4',
    ),
    Question(
      question: 'What is the capital of France?',
      choices: ['Paris', 'London', 'Berlin', 'Rome'],
      goodChoice: 'Paris',
    ),
    Question(
      question: 'Which planet is known as the Red Planet?',
      choices: ['Earth', 'Mars', 'Jupiter', 'Venus'],
      goodChoice: 'Mars',
    ),
    Question(
      question: 'What is the boiling point of water?',
      choices: ['90°C', '100°C', '80°C', '120°C'],
      goodChoice: '100°C',
    ),
  ];
}
