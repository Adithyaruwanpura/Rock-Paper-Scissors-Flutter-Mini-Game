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

class _RockPaperScissorsState extends State<RockPaperScissors>
    with SingleTickerProviderStateMixin {
  final List<String> choices = ['🪨', '📄', '✂️'];

  String userChoice = '';
  String computerChoice = '';
  String result = 'Make your move!';

  int userScore = 0;
  int computerScore = 0;

  void playGame(String choice) {
    final random = Random();
    String compChoice = choices[random.nextInt(3)];

    setState(() {
      userChoice = choice;
      computerChoice = compChoice;
      result = determineWinner(choice, compChoice);
    });
  }

  String determineWinner(String user, String computer) {
    if (user == computer) {
      return "It's a Draw!";
    } else if ((user == '🪨' && computer == '✂️') ||
        (user == '📄' && computer == '🪨') ||
        (user == '✂️' && computer == '📄')) {
      userScore++;
      return "You Win! 🎉";
    } else {
      computerScore++;
      return "Computer Wins! 🤖";
    }
  }

  void resetGame() {
    setState(() {
      userScore = 0;
      computerScore = 0;
      userChoice = '';
      computerChoice = '';
      result = 'Game Reset! Make your move!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4e73df), Color(0xFF1cc88a)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Text(
                "Rock Paper Scissors",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              _buildScoreCard(),

              Column(
                children: [
                  Text(
                    "You: $userChoice",
                    style: const TextStyle(fontSize: 40, color: Colors.white),
                  ),
                  Text(
                    "Computer: $computerChoice",
                    style: const TextStyle(fontSize: 40, color: Colors.white),
                  ),
                ],
              ),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: Text(
                  result,
                  key: ValueKey(result),
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: choices
                    .map((choice) => _buildGameButton(choice))
                    .toList(),
              ),

              ElevatedButton(
                onPressed: resetGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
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

  Widget _buildScoreCard() {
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

  Widget _buildGameButton(String emoji) {
    return GestureDetector(
      onTap: () => playGame(emoji),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(2, 4),
            ),
          ],
        ),
        child: Text(emoji, style: const TextStyle(fontSize: 30)),
      ),
    );
  }
}
