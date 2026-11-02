import 'package:flutter/material.dart';
import 'user_model.dart';

void main() {
  runApp(const MaterialApp(home: FreezedTaskScreen()));
}

class FreezedTaskScreen extends StatefulWidget {
  const FreezedTaskScreen({super.key});

  @override
  State<FreezedTaskScreen> createState() => _FreezedTaskScreenState();
}

class _FreezedTaskScreenState extends State<FreezedTaskScreen> {
  UserModel _user = const UserModel(name: 'Gulstan', score: 10);

  void _addPoints() {
    setState(() {
      _user = _user.copyWith(score: _user.score + 5);
    });
  }

  @override
  Widget build(BuildContext context) {
    final copySame = const UserModel(name: 'Gulstan', score: 10);
    final isEqual = _user == copySame;

    return Scaffold(
      appBar: AppBar(title: const Text('Freezed Task')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_user.toString(), style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 12),
            Text('Равен стартовому: $isEqual'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addPoints,
              child: const Text('+5 очков (copyWith)'),
            ),
          ],
        ),
      ),
    );
  }
}