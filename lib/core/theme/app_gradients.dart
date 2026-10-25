import 'package:flutter/material.dart';

/// Gradientes do design system (sempre 135° = topLeft → bottomRight).
/// Texto branco por cima; paleta escolhida p/ contraste ≥ 4.5:1.
/// NÃO usar amarelo/laranja claro com texto branco.
class AppGradients {
  AppGradients._();

  static LinearGradient of(List<Color> colors) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: colors,
      );

  // Frase do dia / marca (rótulo em gold por cima)
  static const verseOfDay = [Color(0xFF001A47), Color(0xFF0B3A8C)];

  // Categorias
  static const fe = [Color(0xFF1D4ED8), Color(0xFF2F66E0)];
  static const amor = [Color(0xFFBE185D), Color(0xFFDB2777)];
  static const gratidao = [Color(0xFFB45309), Color(0xFFC2570C)];
  static const esperanca = [Color(0xFF0F766E), Color(0xFF0E7A86)];
  static const bomDia = [Color(0xFF0369A1), Color(0xFF0C7BB3)];
  static const boaNoite = [Color(0xFF1E293B), Color(0xFF0F172A)];

  /// Paleta cíclica para categorias novas (mantém contraste com branco).
  static const palette = [fe, amor, gratidao, esperanca, bomDia, boaNoite];

  /// Gradiente por índice (para categorias sem gradiente próprio).
  static List<Color> byIndex(int i) => palette[i % palette.length];
}
