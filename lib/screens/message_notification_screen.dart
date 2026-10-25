import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_gradients.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../shared/widgets/buttons.dart';
import '../widgets/share_helper.dart';

/// Tela aberta ao TOCAR na notificação diária: mostra a frase (via payload),
/// com copiar e enviar — no gradiente navy da marca.
class MessageNotificationScreen extends StatelessWidget {
  const MessageNotificationScreen({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration:
            BoxDecoration(gradient: AppGradients.of(AppGradients.verseOfDay)),
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.x2),
                  child: IconPillButton(
                    icon: LucideIcons.arrowLeft,
                    tooltip: 'Voltar',
                    foreground: Colors.white,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.x6),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.x6),
                  decoration: BoxDecoration(
                    color: AppColors.onGradientSurface,
                    borderRadius: BorderRadius.circular(AppRadii.verseCard),
                    border:
                        Border.all(color: Colors.white.withValues(alpha: 0.26)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(LucideIcons.sparkles,
                          size: 34, color: AppColors.gold),
                      const SizedBox(height: 18),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.verseHighlight
                            .copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.x6, 0, AppSpacing.x6, AppSpacing.x8),
                child: Row(
                  children: [
                    Expanded(
                      child: GradientPillButton(
                        label: 'Copiar',
                        icon: LucideIcons.copy,
                        onPressed: () async {
                          await ShareHelper.copy(message);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Frase copiada!')),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          foregroundColor: AppColors.navy,
                          minimumSize: const Size(0, 48),
                        ),
                        onPressed: () => ShareHelper.share(message),
                        icon: const Icon(LucideIcons.share2, size: 18),
                        label: const Text('Enviar'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
