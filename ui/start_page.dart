import 'package:flutter/material.dart';
import 'widget/button.dart';

class StartPage extends StatefulWidget {
  final void Function(String) onStart;

  const StartPage({super.key, required this.onStart});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  final TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.pink[50],
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/w9/quiz-logo.png',
              width: 200,
              height: 200,
            ),
            const SizedBox(height: 30),
            const Text(
              'Enter your name to start',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          const SizedBox(height: 20),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
              labelText: 'Your Name',
            ),
          ),
          const SizedBox(height: 20),
          QuizButton(
            text: 'Start Quiz',
            onPressed: () {
              if (_nameController.text.isNotEmpty) {
                widget.onStart(_nameController.text);
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter your name')),
                );
              }
            },
          ),
          ],
        ),
      ),
    );
  }
}
