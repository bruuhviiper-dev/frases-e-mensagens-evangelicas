import 'package:flutter/material.dart';

/// Tokens de COR do design system (Frases e Mensagens Evangélicas).
/// Nenhuma tela deve usar cor "solta" — sempre referenciar daqui ou do tema.
class AppColors {
  AppColors._();

  // ---- Marca (igual ao fundo da abertura / ícone) ----
  static const navy = Color(0xFF001A47);
  static const navyLight = Color(0xFF0B3A8C);
  static const gold = Color(0xFFF5B82E);

  // ---- Tema claro ----
  static const background = Color(0xFFF3F6FC);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF0B1530);
  static const textMuted = Color(0xFF55607A);
  static const border = Color(0xFFE3E8F3);
  static const navPill = Color(0xFFDCE6FA);

  // ---- Tema escuro ----
  static const dBackground = Color(0xFF0A1224);
  static const dSurface = Color(0xFF121C33);
  static const dTextPrimary = Color(0xFFE8EDF8);
  static const dTextMuted = Color(0xFF9AA6C0);
  static const dBorder = Color(0xFF22304F);
  static const dNavPill = Color(0xFF1C2B4D);

  /// Fundo do botão "remover anúncios" (gold 22%).
  static Color get adsButtonBg => gold.withValues(alpha: 0.22);

  /// Sobreposição branca usada em botões sobre gradiente (18%).
  static Color get onGradientSurface => Colors.white.withValues(alpha: 0.18);
}
