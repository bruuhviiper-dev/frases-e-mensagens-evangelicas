import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import 'buttons.dart';

/// Card "Frase do dia": gradiente navy, rótulo em gold, frase em Lora,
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
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppGradients.of(AppGradients.verseOfDay),
        borderRadius: BorderRadius.circular(AppRadii.verseCard),
      ),
      padding: const EdgeInsets.all(AppSpacing.x5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.sparkles, size: 16, color: AppColors.gold),
              const SizedBox(width: 6),
              Text(label,
                  style: AppTextStyles.overline.copyWith(color: AppColors.gold)),
            ],
          ),
          const SizedBox(height: AppSpacing.x3),
          Text(
            text,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.verseHighlight.copyWith(color: Colors.white),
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
    );
  }
}
