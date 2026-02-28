import 'package:flutter/material.dart';

class ScoreCard extends StatelessWidget {
  final int userScore;
  final int computerScore;
  final int winStreak;

  const ScoreCard({
    super.key,
    required this.userScore,
    required this.computerScore,
    required this.winStreak,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
        child: Column(
          children: [
            const Text(
              "Score",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "You: $userScore  |  Computer: $computerScore",
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 5),
            Text(
              "Win Streak: $winStreak",
              style: const TextStyle(fontSize: 16, color: Colors.green),
            ),
          ],
        ),
      ),
    );
  }
}
