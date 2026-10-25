/// Tokens de ESPAÇAMENTO e RAIO (escala 4/8 pt).
class AppSpacing {
  AppSpacing._();

  // Escala base
  static const x1 = 4.0;
  static const x2 = 8.0;
  static const x3 = 12.0;
  static const x4 = 16.0;
  static const x5 = 20.0;
  static const x6 = 24.0;
  static const x8 = 32.0;

  // Semânticos
  static const screenPadding = 20.0; // margem lateral das telas
  static const cardGap = 12.0; // espaço entre cards
  static const categoryCardHeight = 120.0; // altura do card de categoria
  static const minTouch = 44.0; // alvo de toque mínimo
}

/// Tokens de RAIO de borda.
class AppRadii {
  AppRadii._();

  static const verseCard = 24.0;
  static const categoryCard = 20.0;
  static const iconChip = 12.0;
  static const pill = 22.0;
  static const sheet = 24.0;
  static const button = 16.0;
}
