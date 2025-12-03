import 'package:uuid/uuid.dart';

class Player{

  final String id;
  final String name;
  
  Player({required this.name}): id = Uuid().v4();

}