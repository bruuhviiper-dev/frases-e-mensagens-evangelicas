import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../services/rate_prompt.dart';

/// Helper de compartilhamento/cópia (texto).
class ShareHelper {
  ShareHelper._();

  static Future<void> share(String text) async {
    await SharePlus.instance.share(ShareParams(text: text));
    // Compartilhar = sinal positivo: conta p/ pedir a avaliação nativa do Google
    // num bom momento (cartão In-App Review, só uma vez). Cobre cards + frase do dia.
    await RatePrompt.registerPositiveAction();
  }

  static Future<void> copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }
}
