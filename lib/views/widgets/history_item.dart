import 'package:flutter/material.dart';
import '../../models/game_state.dart';

/// Widget que representa un ítem en el historial de intentos realizados.
class HistoryItem extends StatelessWidget {
  final GameGuess guess;
  final int index;

  const HistoryItem({super.key, required this.guess, required this.index});

  @override
  Widget build(BuildContext context) {
    final (icon, label, color) = switch (guess.result) {
      GuessResult.tooLow => (
          Icons.arrow_upward_rounded,
          'Mayor',
          const Color(0xFF2563EB),
        ),
      GuessResult.tooHigh => (
          Icons.arrow_downward_rounded,
          'Menor',
          const Color(0xFFDC2626),
        ),
      GuessResult.correct => (
          Icons.check_rounded,
          '¡Correcto!',
          const Color(0xFF16A34A),
        ),
    };

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              '$index',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            '${guess.guess}',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF111827),
            ),
          ),
          const Spacer(),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 4),
              Icon(icon, size: 14, color: color),
            ],
          ),
        ],
      ),
    );
  }
}
