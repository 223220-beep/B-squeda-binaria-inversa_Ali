import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/game_viewmodel.dart';
import 'game_view.dart';

/// HomeView — Pantalla inicial del juego.
/// Muestra las instrucciones del juego y permite llamar al ViewModel para iniciar la partida.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Spacer(flex: 2),

              // ─── Logo / Icono minimalista ───────────────────────────────
              Center(
                child: Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: const Icon(
                    Icons.psychology_outlined,
                    color: Colors.white,
                    size: 44,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // ─── Encabezado minimalista ──────────────────────────────────
              const Text(
                'Adivina\nel Número',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                  height: 1.1,
                  letterSpacing: -1,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                'Piensa un número del 1 al 100.\nNosotros intentaremos adivinarlo.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade500,
                  height: 1.6,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const Spacer(flex: 2),

              // ─── Reglas de juego ─────────────────────────────────────────
              _RuleRow(
                icon: Icons.pin_outlined,
                text: 'Elige un número del 1 al 100',
              ),
              const SizedBox(height: 14),
              _RuleRow(
                icon: Icons.refresh_rounded,
                text: 'Responde si nuestro intento es mayor o menor',
              ),
              const SizedBox(height: 14),
              _RuleRow(
                icon: Icons.flag_outlined,
                text: 'Tenemos solo 7 intentos para acertar',
              ),

              const Spacer(flex: 3),

              // ─── Inicialización del Juego mediante el ViewModel ───────────
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    // Inicializar el estado de la partida
                    context.read<GameViewModel>().startGame();
                    
                    // Navegar a la pantalla del juego
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const GameView(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF111827),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Comenzar',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _RuleRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _RuleRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF111827)),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF374151),
              height: 1.5,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
