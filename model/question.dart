import 'package:uuid/uuid.dart';


class Question{

  final String id;
  final String question;
  final List<String> choices;
  final String goodChoice;

  Question({required this.question, required this.choices, required this.goodChoice}): id = const Uuid().v4();
  
}