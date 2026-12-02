import 'package:flutter/material.dart';
import 'terminal.dart';

class Bienvenida extends StatelessWidget {
  const Bienvenida({super.key});

  void _entrar(BuildContext context, bool principiante) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => TerminalScreen(principiante: principiante),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.asset('assets/logo.png', width: 140),
                ),
                const SizedBox(height: 32),
                const Text(
                  '¡Bienvenido a CMD for Dummies!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F2540),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Aprende a utilizar la terminal paso a paso.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 28),
                const Text(
                  '¿Cómo quieres aprender?',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Color(0xFF0F2540),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _boton('Principiante', const Color(0xFF1FA463),
                        () => _entrar(context, true)),
                    const SizedBox(width: 16),
                    _boton('Avanzado', const Color(0xFF2670E0),
                        () => _entrar(context, false)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _boton(String texto, Color color, VoidCallback onTap) {
    return Flexible(
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(140, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text(texto,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}