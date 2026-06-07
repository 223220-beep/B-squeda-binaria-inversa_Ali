import 'package:flutter/foundation.dart';
import '../models/game_state.dart';

/// GameViewModel — Capa ViewModel (MVVM)
/// Gestiona el estado (`GameState`) y expone comandos/métodos para la vista.
/// Actúa como el puente de lógica y reactividad usando ChangeNotifier.
class GameViewModel extends ChangeNotifier {
  GameState _state = GameState.initial();

  // ─── Getters del Estado expuestos a la Vista ──────────────────────────────

  GameState get state => _state;
  int get currentGuess => _state.currentGuess;
  int get attempts => _state.attempts;
  int get maxAttempts => _state.maxAttempts;
  GameStatus get status => _state.status;
  List<GameGuess> get history => _state.history;
  bool get isPlaying => _state.status == GameStatus.playing;
  bool get isWon => _state.status == GameStatus.won;
  bool get isLost => _state.status == GameStatus.lost;
  int get attemptsLeft => _state.maxAttempts - _state.attempts + 1;
  int get low => _state.low;
  int get high => _state.high;

  // ─── Métodos/Comandos ejecutados desde la Vista ───────────────────────────

  /// Inicia una nueva partida con el rango especificado.
  void startGame({int min = 1, int max = 100}) {
    final firstGuess = ((min + max) / 2).round();
    _state = GameState(
      low: min,
      high: max,
      currentGuess: firstGuess,
      attempts: 1,
      maxAttempts: 7,
      status: GameStatus.playing,
      history: [],
      minRange: min,
      maxRange: max,
    );
    notifyListeners();
  }

  /// Indica al ViewModel que el número pensado es MAYOR.
  void numberIsHigher() {
    if (!isPlaying) return;

    final updatedHistory = [
      ..._state.history,
      GameGuess(guess: _state.currentGuess, result: GuessResult.tooLow),
    ];

    final newLow = _state.currentGuess + 1;
    final newHigh = _state.high;

    // Caso de contradicción por parte del usuario
    if (newLow > newHigh) {
      _state = _state.copyWith(
        status: GameStatus.lost,
        history: updatedHistory,
      );
      notifyListeners();
      return;
    }

    _advance(newLow: newLow, newHigh: newHigh, history: updatedHistory);
  }

  /// Indica al ViewModel que el número pensado es MENOR.
  void numberIsLower() {
    if (!isPlaying) return;

    final updatedHistory = [
      ..._state.history,
      GameGuess(guess: _state.currentGuess, result: GuessResult.tooHigh),
    ];

    final newLow = _state.low;
    final newHigh = _state.currentGuess - 1;

    // Caso de contradicción por parte del usuario
    if (newLow > newHigh) {
      _state = _state.copyWith(
        status: GameStatus.lost,
        history: updatedHistory,
      );
      notifyListeners();
      return;
    }

    _advance(newLow: newLow, newHigh: newHigh, history: updatedHistory);
  }

  /// Indica al ViewModel que el número adivinado es CORRECTO.
  void correctGuess() {
    if (!isPlaying) return;
    _state = _state.copyWith(
      status: GameStatus.won,
      history: [
        ..._state.history,
        GameGuess(guess: _state.currentGuess, result: GuessResult.correct),
      ],
    );
    notifyListeners();
  }

  /// Reinicia el ViewModel al estado inicial.
  void resetGame() {
    _state = GameState.initial();
    notifyListeners();
  }

  // ─── Lógica interna (Búsqueda Binaria) ────────────────────────────────────

  void _advance({
    required int newLow,
    required int newHigh,
    required List<GameGuess> history,
  }) {
    final newGuess = ((newLow + newHigh) / 2).round();
    final newAttempts = _state.attempts + 1;
    final outOfAttempts = newAttempts > _state.maxAttempts;

    _state = _state.copyWith(
      low: newLow,
      high: newHigh,
      currentGuess: newGuess,
      attempts: newAttempts,
      history: history,
      status: outOfAttempts ? GameStatus.lost : GameStatus.playing,
    );
    notifyListeners();
  }
}
