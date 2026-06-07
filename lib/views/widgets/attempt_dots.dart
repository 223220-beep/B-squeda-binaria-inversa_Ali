import 'package:flutter/material.dart';

/// Puntos de progreso minimalistas que reflejan el uso de intentos restantes.
class AttemptDots extends StatelessWidget {
  final int total;
  final int used;

  const AttemptDots({super.key, required this.total, required this.used});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final isUsed = i < used;
        final isCurrent = i == used - 1;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: isCurrent ? 10 : 8,
          height: isCurrent ? 10 : 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isUsed
                ? const Color(0xFF111827)
                : const Color(0xFFE5E7EB),
          ),
        );
      }),
    );
  }
}
