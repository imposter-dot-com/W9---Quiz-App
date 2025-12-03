import 'package:uuid/uuid.dart';
import '../model/player.dart';

class Answer{

  final String id;
  final String answerChoice;
  final Player player;
  final String questionId;

  Answer({required this.answerChoice, required this.player, required this.questionId}): id = Uuid().v4();

  bool isGood(String correctAnswer){
    return answerChoice == correctAnswer;
  }
}