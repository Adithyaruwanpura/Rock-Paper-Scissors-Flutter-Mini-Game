class Leaderboard {
  static List<int> highScores = [];

  static void addScore(int score) {
    highScores.add(score);
    highScores.sort((b, a) => a.compareTo(b)); // descending
    if (highScores.length > 5) highScores = highScores.sublist(0, 5);
  }
}
