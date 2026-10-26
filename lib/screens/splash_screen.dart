import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Splash da marca (Frases e Mensagens Evangélicas): a LOGO do app (a mesma do
/// ícone instalado e da loja) sobre o azul-marinho da marca, com um spinner
/// dourado. É desenhada por cima do app e esmaece (sem "piscar"), ver _RootGate.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  // Azul-marinho da logo (combina com o ícone) + dourado da cruz.
  static const _c1 = Color(0xFF0A1E4A);
  static const _c2 = Color(0xFF020B22);
  static const _gold = Color(0xFFFEDC7A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [_c1, _c2],
          ),
        ),
        child: Stack(
          children: [
            // Brilho celestial suave atrás da logo.
            Center(
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      _gold.withValues(alpha: 0.18),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // LOGO real do app (mesma do ícone/loja).
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(34),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.35),
                          blurRadius: 36,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(34),
                      child: Image.asset(
                        'assets/icon/icon.png',
                        width: 150,
                        height: 150,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  // Spinner dourado.
                  const SizedBox(
                    width: 34,
                    height: 34,
                    child: CircularProgressIndicator(
                      strokeWidth: 3.4,
                      valueColor: AlwaysStoppedAnimation<Color>(_gold),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: 28 + MediaQuery.of(context).viewPadding.bottom),
                child: Text(
                  'por Phantom Tecnologia',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.82),
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
