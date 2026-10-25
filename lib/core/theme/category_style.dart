import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'app_gradients.dart';

/// Estilo visual de cada categoria (gradiente novo + ícone de traço),
/// na CAMADA DE UI — não altera os dados em verses.dart.
class CategoryStyle {
  const CategoryStyle(this.gradient, this.icon);
  final List<Color> gradient;
  final IconData icon;
}

const Map<String, CategoryStyle> _byId = {
  'fe': CategoryStyle(AppGradients.fe, LucideIcons.cross),
  'amordeus': CategoryStyle(AppGradients.amor, LucideIcons.heart),
  'gratidao': CategoryStyle(AppGradients.gratidao, LucideIcons.star),
  'esperanca': CategoryStyle(AppGradients.esperanca, LucideIcons.sunrise),
  'bomdia': CategoryStyle(AppGradients.bomDia, LucideIcons.sun),
  'boanoite': CategoryStyle(AppGradients.boaNoite, LucideIcons.moon),
  'oracao': CategoryStyle(AppGradients.esperanca, LucideIcons.church),
  'protecao': CategoryStyle(AppGradients.fe, LucideIcons.shield),
  'bencaos': CategoryStyle(AppGradients.gratidao, LucideIcons.sparkles),
  'perseveranca': CategoryStyle(AppGradients.amor, LucideIcons.flame),
  'paz': CategoryStyle(AppGradients.esperanca, LucideIcons.feather),
  'louvor': CategoryStyle(AppGradients.amor, LucideIcons.music),
  'palavra': CategoryStyle(AppGradients.bomDia, LucideIcons.bookOpen),
  'mensagens': CategoryStyle(AppGradients.fe, LucideIcons.messageCircle),
  'milagres': CategoryStyle(AppGradients.gratidao, LucideIcons.sparkle),
  'reflexao': CategoryStyle(AppGradients.boaNoite, LucideIcons.moonStar),
};

/// Estilo da categoria por id; fallback cíclico p/ ids novos.
CategoryStyle categoryStyle(String id, int index) =>
    _byId[id] ??
    CategoryStyle(AppGradients.byIndex(index), LucideIcons.bookOpen);
