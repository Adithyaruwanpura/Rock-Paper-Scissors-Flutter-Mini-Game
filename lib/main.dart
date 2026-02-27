import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RockPaperScissors(),
    );
  }
}

class RockPaperScissors extends StatefulWidget {
  const RockPaperScissors({super.key});

  @override
  State<RockPaperScissors> createState() => _RockPaperScissorsState();
}

class _RockPaperScissorsState extends State<RockPaperScissors> {
  final List<String> choices = ['Rock', 'Paper', 'Scissors'];

  String userChoice = '';
  String computerChoice = '';
  String result = '';

  int userScore = 0;
  int computerScore = 0;

  void playGame(String choice) {
    final random = Random();

    setState(() {
      userChoice = choice;
      computerChoice = choices[random.nextInt(3)];
      result = determineWinner(userChoice, computerChoice);
    });
  }

  String determineWinner(String user, String computer) {
    if (user == computer) {
      return "It's a Draw!";
    } else if ((user == 'Rock' && computer == 'Scissors') ||
        (user == 'Paper' && computer == 'Rock') ||
        (user == 'Scissors' && computer == 'Paper')) {
      userScore++;
      return "You Win!";
    } else {
      computerScore++;
      return "Computer Wins!";
    }
  }

  void resetGame() {
    setState(() {
      userScore = 0;
      computerScore = 0;
      userChoice = '';
      computerChoice = '';
      result = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],

      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 4,
        centerTitle: true,
        title: const Text(
          "Rock Paper Scissors",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "Score",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              Text("You: $userScore", style: const TextStyle(fontSize: 18)),
              Text(
                "Computer: $computerScore",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 40),

              Text("Your Choice: $userChoice"),
              Text("Computer Choice: $computerChoice"),

              const SizedBox(height: 30),

              Text(
                result.isEmpty ? "Game Reset. Make your move!" : result,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildGameButton("Rock"),
                  _buildGameButton("Paper"),
                  _buildGameButton("Scissors"),
                ],
              ),

              const SizedBox(height: 60),

              ElevatedButton(
                onPressed: resetGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  elevation: 6,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Reset Game",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGameButton(String text) {
    return ElevatedButton(
      onPressed: () => playGame(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        elevation: 6,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }
}
