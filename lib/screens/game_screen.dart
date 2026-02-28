import 'dart:math';
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:audioplayers/audioplayers.dart';
import '../widgets/score_card.dart';
import '../widgets/game_button.dart';
import '../utils/leaderboard.dart';

class GameScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const GameScreen({
    super.key,
    required this.toggleTheme,
    required this.isDarkMode,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final List<String> choices = ['🪨', '📄', '✂️'];
  final AudioPlayer audioPlayer = AudioPlayer();
  late ConfettiController confettiController;

  String userChoice = '';
  String computerChoice = '';
  String result = 'Make your move!';

  int userScore = 0;
  int computerScore = 0;
  int winStreak = 0;
  final int bestOf = 5; // first to 3 wins

  @override
  void initState() {
    super.initState();
    confettiController = ConfettiController(
      duration: const Duration(seconds: 1),
    );
  }

  void playGame(String choice) async {
    final random = Random();
    String compChoice = choices[random.nextInt(3)];

    setState(() {
      userChoice = choice;
      computerChoice = compChoice;
      result = determineWinner(choice, compChoice);
    });

    // Play sound
    String soundFile = 'sounds/draw.mp3';
    if (result.contains("Win")) {
      soundFile = 'sounds/win.mp3';
    } else if (result.contains("Computer")) {
      soundFile = 'sounds/lose.mp3';
    }
    await audioPlayer.play(AssetSource(soundFile));

    // Confetti on user win
    if (result.contains("Win")) {
      confettiController.play();
      winStreak++;
    } else {
      winStreak = 0;
    }

    // Check best-of-5
    if (userScore == (bestOf / 2).ceil() ||
        computerScore == (bestOf / 2).ceil()) {
      String matchWinner = userScore > computerScore
          ? "You Won the Match! 🎉"
          : "Computer Won the Match! 🤖";
      setState(() {
        result = matchWinner;
      });

      // Add to leaderboard if user won
      if (userScore > computerScore) Leaderboard.addScore(userScore);
    }
  }

  String determineWinner(String user, String computer) {
    if (user == computer) return "It's a Draw!";
    if ((user == '🪨' && computer == '✂️') ||
        (user == '📄' && computer == '🪨') ||
        (user == '✂️' && computer == '📄')) {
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
      result = 'Game Reset! Make your move!';
      winStreak = 0;
    });
    confettiController.stop();
  }

  @override
  void dispose() {
    confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: widget.isDarkMode
                    ? [Colors.grey[900]!, Colors.black]
                    : [Color(0xFF4e73df), Color(0xFF1cc88a)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 50),
                      const Text(
                        "Rock Paper Scissors",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          widget.isDarkMode
                              ? Icons.wb_sunny
                              : Icons.nightlight_round,
                          color: Colors.white,
                        ),
                        onPressed: widget.toggleTheme,
                      ),
                    ],
                  ),

                  ScoreCard(
                    userScore: userScore,
                    computerScore: computerScore,
                    winStreak: winStreak,
                  ),

                  Column(
                    children: [
                      Text(
                        "You: $userChoice",
                        style: const TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "Computer: $computerChoice",
                        style: const TextStyle(
                          fontSize: 40,
                          color: Colors.white,
                        ),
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
                        .map(
                          (c) => GameButton(emoji: c, onTap: () => playGame(c)),
                        )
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

                  // Leaderboard display
                  const SizedBox(height: 10),
                  Text(
                    "Leaderboard: ${Leaderboard.highScores.join(', ')}",
                    style: const TextStyle(
                      color: Colors.yellowAccent,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
