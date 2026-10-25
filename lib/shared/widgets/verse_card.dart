import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import 'buttons.dart';

/// Card "Frase do dia": gradiente navy com camadas temáticas (brilho dourado,
/// luz suave e marca d'água de brilho), rótulo em gold, frase em Lora e
/// ações Ver mais / copiar / compartilhar.
class VerseCard extends StatelessWidget {
  const VerseCard({
    super.key,
    required this.text,
    required this.onVerMais,
    required this.onCopy,
    required this.onShare,
    this.label = 'FRASE DO DIA',
  });

  final String text;
  final String label;
  final VoidCallback onVerMais;
  final VoidCallback onCopy;
  final VoidCallback onShare;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.verseCard),
      child: DecoratedBox(
        decoration:
            BoxDecoration(gradient: AppGradients.of(AppGradients.verseOfDay)),
        child: Stack(
          children: [
            // Brilho dourado (luz divina) no topo.
            Positioned(
                left: -30,
                top: -50,
                child: _glow(200, AppColors.gold.withValues(alpha: 0.22))),
            // Luz suave branca à direita, p/ profundidade.
            Positioned(
                right: -60,
                bottom: -40,
                child: _glow(200, Colors.white.withValues(alpha: 0.06))),
            // Marca d'água de brilho.
            Positioned(
              right: -18,
              bottom: -24,
              child: Icon(LucideIcons.sparkles,
                  size: 128, color: AppColors.gold.withValues(alpha: 0.10)),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.x5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(LucideIcons.sparkles,
                          size: 16, color: AppColors.gold),
                      const SizedBox(width: 6),
                      Text(label,
                          style: AppTextStyles.overline
                              .copyWith(color: AppColors.gold)),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.x3),
                  Text(
                    text,
                    maxLines: 5,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.verseHighlight
                        .copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: AppSpacing.x5),
                  Row(
                    children: [
                      GradientPillButton(
                          label: 'Ver mais',
                          icon: LucideIcons.bookOpen,
                          onPressed: onVerMais),
                      const Spacer(),
                      IconPillButton(
                        icon: LucideIcons.copy,
                        tooltip: 'Copiar frase',
                        background: AppColors.onGradientSurface,
                        foreground: Colors.white,
                        onPressed: onCopy,
                      ),
                      const SizedBox(width: 8),
                      IconPillButton(
                        icon: LucideIcons.share2,
                        tooltip: 'Compartilhar frase',
                        background: AppColors.onGradientSurface,
                        foreground: Colors.white,
                        onPressed: onShare,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _glow(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      );
}
