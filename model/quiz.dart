import 'package:uuid/uuid.dart';
import '../model/question.dart';
import '../model/answer.dart';

class Quiz {
  final String id;
  final List<Question> questions;
  final List<Answer> answers;

  Quiz({required this.questions})
    : id = const Uuid().v4(),
    answers = [];

  void submitAnswer(Answer answer){
    answers.add(answer);
  }

  int get totalCorrectAnswer {
    int correct = 0;
    for (var answer in answers) {
      final question = questions.firstWhere((q) => q.id == answer.questionId);
      if (answer.isGood(question.goodChoice)) {
        correct++;
      }
    }
    return correct;
  }
}
