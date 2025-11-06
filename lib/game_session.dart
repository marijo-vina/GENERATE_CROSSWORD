import 'dart:async';
import 'model.dart';

class GameSession {
  final CrosswordPuzzleGame puzzle;
  final int score;
  final int tiempoRestante;
  final bool isGameOver;

  GameSession({
    required this.puzzle,
    this.score = 0,
    this.tiempoRestante = 120,
    this.isGameOver = false,
  });

  GameSession copyWith({
    CrosswordPuzzleGame? puzzle,
    int? score,
    int? tiempoRestante,
    bool? isGameOver,
  }) {
    return GameSession(
      puzzle: puzzle ?? this.puzzle,
      score: score ?? this.score,
      tiempoRestante: tiempoRestante ?? this.tiempoRestante,
      isGameOver: isGameOver ?? this.isGameOver,
    );
  }
}
