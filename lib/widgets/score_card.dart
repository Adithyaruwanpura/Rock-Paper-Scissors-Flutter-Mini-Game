import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  final int userScore;
  final int computerScore;

  const ScoreCard({
    super.key,
    required this.userScore,
    required this.computerScore,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        child: Column(
          children: [
            const Text(
              "Score",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("You: $userScore", style: const TextStyle(fontSize: 18)),
            Text(
              "Computer: $computerScore",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
