import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(Quiz());
}

class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: QuizScreen());
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  String card1 = "♠";
  String card2 = "♦";
  String card3 = "♣";
  String card4 = "♥";
  String joker = "🃏";

  String result = "❔";

  void selectCards() {
    int random = Random().nextInt(3);
    setState(() {
      if (random == 0) {
        result = "♥";
      } else {
        result = "🃏";
      }
    });
  }

  void reset() {
    setState(() {
      result = "❔";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(result, style: TextStyle(fontSize: 20)),
                SizedBox(width: 10),
                Text(result, style: TextStyle(fontSize: 20)),
                SizedBox(width: 10),
                Text(result, style: TextStyle(fontSize: 20)),
                SizedBox(width: 10),
              ],
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: selectCards,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
              child: Text(
                "selectCards",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: reset,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
              ),
              child: Text(
                "Reset",
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
