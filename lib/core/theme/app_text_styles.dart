import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tokens de TIPOGRAFIA.
/// - Interface: Plus Jakarta Sans (500/600/700)
/// - Frases em destaque: Lora (500)
///
/// Estilos sem cor de propósito: a cor vem do tema (textTheme) ou de um
/// `.copyWith(color: ...)` quando sobre gradiente. Assim nenhuma tela usa
/// tamanho/peso "solto".
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _ui(double size, FontWeight w,
          {double? height, double? spacing}) =>
      GoogleFonts.plusJakartaSans(
        fontSize: size,
        fontWeight: w,
        height: height,
        letterSpacing: spacing,
      );

  // Interface
  static TextStyle get barTitle => _ui(18, FontWeight.w700, height: 24 / 18);
  static TextStyle get sectionTitle =>
      _ui(18, FontWeight.w700, height: 24 / 18);
  static TextStyle get categoryName =>
      _ui(16, FontWeight.w700, height: 20 / 16);
  static TextStyle get caption => _ui(13, FontWeight.w500, height: 18 / 13);
  static TextStyle get button => _ui(15, FontWeight.w700);
  static TextStyle get body => _ui(15, FontWeight.w500, height: 22 / 15);

  /// Rótulo "FRASE DO DIA" — 12 w700, letterSpacing 0.08em.
  static TextStyle get overline =>
      _ui(12, FontWeight.w700, spacing: 12 * 0.08);

  // Navegação inferior
  static TextStyle get navActive => _ui(12, FontWeight.w700);
  static TextStyle get navInactive => _ui(12, FontWeight.w600);

  /// Frase em destaque (Frase do dia e visualização) — Lora 22/32 w500.
  static TextStyle get verseHighlight => GoogleFonts.lora(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        height: 32 / 22,
      );

  /// Frase nas listas — Lora, um pouco menor.
  static TextStyle get verseBody => GoogleFonts.lora(
        fontSize: 17,
        fontWeight: FontWeight.w500,
        height: 26 / 17,
      );
}
