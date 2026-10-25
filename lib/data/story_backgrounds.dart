import 'package:flutter/material.dart';

/// Fundo de imagem para o cartão de story. Alguns são grátis; os marcados como
/// [premium] fazem parte do valor da loja (temas/pacote/assinatura).
class StoryBg {
  const StoryBg(this.colors, {this.premium = false, this.asset});
  final List<Color> colors;
  final bool premium;

  /// Caminho de uma imagem offline (assets/backgrounds/...). Quando presente,
  /// o fundo usa a foto em vez do gradiente.
  final String? asset;
  bool get isImage => asset != null;

  /// Todos GRÁTIS. Ordem focada no NICHO EVANGÉLICO: arte temática (cruz +
  /// luz divina) e fotos cristãs primeiro; depois gradientes celestiais.
  static const List<StoryBg> all = [
    // ----- ARTE EVANGÉLICA gerada (cruz + luz divina + estrelas) -----
    StoryBg([Color(0xFF0A1E4A), Color(0xFF020B22)],
        asset: 'assets/backgrounds/ev_bg01.jpg'),
    StoryBg([Color(0xFF103A6B), Color(0xFF04122E)],
        asset: 'assets/backgrounds/ev_bg08.jpg'),
    StoryBg([Color(0xFFB45309), Color(0xFF4A1602)],
        asset: 'assets/backgrounds/ev_bg04.jpg'),
    StoryBg([Color(0xFF0F766E), Color(0xFF032A28)],
        asset: 'assets/backgrounds/ev_bg05.jpg'),
    StoryBg([Color(0xFF3A1C71), Color(0xFF14062E)],
        asset: 'assets/backgrounds/ev_bg03.jpg'),
    StoryBg([Color(0xFFBE185D), Color(0xFF4A0624)],
        asset: 'assets/backgrounds/ev_bg07.jpg'),
    StoryBg([Color(0xFF103A6B), Color(0xFF04122E)],
        asset: 'assets/backgrounds/ev_bg02.jpg'),
    StoryBg([Color(0xFF0B1530), Color(0xFF020614)],
        asset: 'assets/backgrounds/ev_bg06.jpg'),
    // ----- fotos cristãs (assets do app) -----
    StoryBg([Color(0xFF1f4037), Color(0xFF99f2c8)],
        asset: 'assets/backgrounds/bg_cruz.png'),
    StoryBg([Color(0xFF2193b0), Color(0xFF6dd5ed)],
        asset: 'assets/backgrounds/bg_ceu.png'),
    StoryBg([Color(0xFF2193b0), Color(0xFF6dd5ed)],
        asset: 'assets/backgrounds/bg_gloria.png'),
    StoryBg([Color(0xFF0f2027), Color(0xFF2c5364)],
        asset: 'assets/backgrounds/bg_pomba.png'),
    StoryBg([Color(0xFF1f4037), Color(0xFF99f2c8)],
        asset: 'assets/backgrounds/bg_luz.png'),
    StoryBg([Color(0xFFf6d365), Color(0xFFff5e62)],
        asset: 'assets/backgrounds/bg_amanhecer.png'),
    // ----- gradientes celestiais (marca navy/gold + céu/esperança/glória) -----
    StoryBg([Color(0xFF001A47), Color(0xFF0B3A8C)]),
    StoryBg([Color(0xFF0369A1), Color(0xFF0C7BB3)]),
    StoryBg([Color(0xFF0F766E), Color(0xFF0E7A86)]),
    StoryBg([Color(0xFF3a1c71), Color(0xFFd76d77), Color(0xFFffaf7b)]),
    StoryBg([Color(0xFF141E30), Color(0xFF243B55)]),
    StoryBg([Color(0xFFB45309), Color(0xFFC2570C)]),
  ];
}
