import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';
import '../viewmodels/game_viewmodel.dart';
import 'widgets/attempt_dots.dart';
import 'widgets/history_item.dart';
import 'widgets/action_button.dart';

/// GameView — Vista principal de la partida (Capa View del MVVM).
/// Suscribe su UI al ViewModel y despliega diferentes interfaces según el estado del juego.
class GameView extends StatelessWidget {
  const GameView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF111827)),
          onPressed: () {
            context.read<GameViewModel>().resetGame();
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          'Adivina el Número',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF111827),
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<GameViewModel>(
        builder: (context, viewModel, _) {
          final status = viewModel.status;

          return switch (status) {
            GameStatus.won => _WonLayout(viewModel: viewModel),
            GameStatus.lost => _LostLayout(viewModel: viewModel),
            _ => _PlayingLayout(viewModel: viewModel),
          };
        },
      ),
    );
  }
}

// ─── Vista principal de adivinanza en progreso ──────────────────────────────

class _PlayingLayout extends StatelessWidget {
  final GameViewModel viewModel;

  const _PlayingLayout({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 8),

            // ─── Indicador minimalista de intentos ─────────────────────────
            AttemptDots(
              total: viewModel.maxAttempts,
              used: viewModel.attempts,
            ),

            const SizedBox(height: 6),

            Text(
              'Intento ${viewModel.attempts} de ${viewModel.maxAttempts}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 24),

            // ─── Carta minimalista central ──────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                children: [
                  Text(
                    '¿Es tu número…?',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade500,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 12),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) => ScaleTransition(
                      scale: animation,
                      child: child,
                    ),
                    child: Text(
                      '${viewModel.currentGuess}',
                      key: ValueKey(viewModel.currentGuess),
                      style: const TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                        height: 1,
                        letterSpacing: -2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Rango actual: ${viewModel.low} – ${viewModel.high}',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ─── Controles del usuario ──────────────────────────────────────
            ActionButton(
              label: 'Mi número es mayor',
              icon: Icons.arrow_upward_rounded,
              onPressed: viewModel.numberIsHigher,
              color: const Color(0xFF2563EB),
            ),
            const SizedBox(height: 10),
            ActionButton(
              label: '¡Es correcto!',
              icon: Icons.check_rounded,
              onPressed: viewModel.correctGuess,
              filled: true,
              color: const Color(0xFF16A34A),
            ),
            const SizedBox(height: 10),
            ActionButton(
              label: 'Mi número es menor',
              icon: Icons.arrow_downward_rounded,
              onPressed: viewModel.numberIsLower,
              color: const Color(0xFFDC2626),
            ),

            const SizedBox(height: 28),

            // ─── Historial de intentos anteriores ────────────────────────────
            if (viewModel.history.isNotEmpty) ...[
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Historial',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade400,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: ListView.builder(
                    itemCount: viewModel.history.length,
                    itemBuilder: (context, i) => HistoryItem(
                      guess: viewModel.history[i],
                      index: i + 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ] else
              const Spacer(),
          ],
        ),
      ),
    );
  }
}

// ─── Vista al ganar ────────────────────────────────────────────────────────

class _WonLayout extends StatelessWidget {
  final GameViewModel viewModel;

  const _WonLayout({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            const Spacer(flex: 2),

            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Color(0xFF16A34A),
                size: 40,
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              '¡Lo logramos!',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
                letterSpacing: -1,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'El número era',
              style: TextStyle(fontSize: 15, color: Colors.grey.shade500),
            ),

            const SizedBox(height: 8),

            Text(
              '${viewModel.currentGuess}',
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w700,
                color: Color(0xFF16A34A),
                letterSpacing: -2,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'en ${viewModel.attempts} ${viewModel.attempts == 1 ? 'intento' : 'intentos'}',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade400,
                fontWeight: FontWeight.w500,
              ),
            ),

            const Spacer(flex: 2),

            if (viewModel.history.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Column(
                  children: viewModel.history
                      .asMap()
                      .entries
                      .map(
                        (e) => HistoryItem(guess: e.value, index: e.key + 1),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 24),
            ],

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => viewModel.startGame(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF111827),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Jugar de nuevo',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                viewModel.resetGame();
                Navigator.of(context).pop();
              },
              child: Text(
                'Volver al inicio',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─── Vista al perder ───────────────────────────────────────────────────────

class _LostLayout extends StatelessWidget {
  final GameViewModel viewModel;

  const _LostLayout({required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            const Spacer(flex: 2),

            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.close_rounded,
                color: Color(0xFFDC2626),
                size: 40,
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              'Sin intentos',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: Color(0xFF111827),
                letterSpacing: -1,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Se agotaron los 7 intentos.\n¿Seguiste las reglas correctamente?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
                height: 1.6,
              ),
            ),

            const Spacer(flex: 2),

            if (viewModel.history.isNotEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE5E7EB)),
                ),
                child: Column(
                  children: viewModel.history
                      .asMap()
                      .entries
                      .map(
                        (e) => HistoryItem(guess: e.value, index: e.key + 1),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 24),
            ],

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () => viewModel.startGame(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF111827),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Intentar de nuevo',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextButton(
              onPressed: () {
                viewModel.resetGame();
                Navigator.of(context).pop();
              },
              child: Text(
                'Volver al inicio',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
