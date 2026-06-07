enum GameStatus { idle, playing, won, lost }

enum GuessResult { tooLow, tooHigh, correct }

class GameGuess {
  final int guess;
  final GuessResult result;

  const GameGuess({required this.guess, required this.result});
}

class GameState {
  final int low;
  final int high;
  final int currentGuess;
  final int attempts;
  final int maxAttempts;
  final GameStatus status;
  final List<GameGuess> history;
  final int minRange;
  final int maxRange;

  const GameState({
    required this.low,
    required this.high,
    required this.currentGuess,
    required this.attempts,
    required this.maxAttempts,
    required this.status,
    required this.history,
    required this.minRange,
    required this.maxRange,
  });

  factory GameState.initial() => const GameState(
        low: 1,
        high: 100,
        currentGuess: 50,
        attempts: 0,
        maxAttempts: 7,
        status: GameStatus.idle,
        history: [],
        minRange: 1,
        maxRange: 100,
      );

  GameState copyWith({
    int? low,
    int? high,
    int? currentGuess,
    int? attempts,
    int? maxAttempts,
    GameStatus? status,
    List<GameGuess>? history,
    int? minRange,
    int? maxRange,
  }) {
    return GameState(
      low: low ?? this.low,
      high: high ?? this.high,
      currentGuess: currentGuess ?? this.currentGuess,
      attempts: attempts ?? this.attempts,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      status: status ?? this.status,
      history: history ?? this.history,
      minRange: minRange ?? this.minRange,
      maxRange: maxRange ?? this.maxRange,
    );
  }
}
