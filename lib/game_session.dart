import 'model.dart';

class GameSession {
  final CrosswordPuzzleGame puzzle;
  final int score;
  final int tiempoRestante;
  final bool isGameOver;
  final String username;

  GameSession({
    required this.puzzle,
    this.score = 0,
    this.tiempoRestante = 120,
    this.isGameOver = false,
    required this.username,
  });

  GameSession copyWith({
    CrosswordPuzzleGame? puzzle,
    int? score,
    int? tiempoRestante,
    bool? isGameOver,
    String? username,
  }) {
    return GameSession(
      puzzle: puzzle ?? this.puzzle,
      score: score ?? this.score,
      tiempoRestante: tiempoRestante ?? this.tiempoRestante,
      isGameOver: isGameOver ?? this.isGameOver,
      username: username ?? this.username,
    );
  }
}
