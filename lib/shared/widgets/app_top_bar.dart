import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import 'buttons.dart';

/// Barra superior da Home: logo (navy + cruz gold), título e ações
/// [remover anúncios, notificações, tema]. Não encosta na barra de status
/// (use dentro de SafeArea ou com padding do topo).
class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    this.title = 'Frases Evangélicas',
    required this.onRemoveAds,
    required this.onNotifications,
    required this.onToggleTheme,
    this.isDark = false,
    this.showRemoveAds = true,
  });

  final String title;
  final VoidCallback onRemoveAds;
  final VoidCallback onNotifications;
  final VoidCallback onToggleTheme;
  final bool isDark;
  final bool showRemoveAds;

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenPadding, 8, AppSpacing.screenPadding - 6, 8),
      child: Row(
        children: [
          // Logo chip
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: AppGradients.of(AppGradients.verseOfDay),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(LucideIcons.cross, size: 20, color: AppColors.gold),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.barTitle.copyWith(color: onSurface),
            ),
          ),
          if (showRemoveAds)
            IconPillButton(
              icon: LucideIcons.ban,
              tooltip: 'Remover anúncios',
              background: AppColors.adsButtonBg,
              foreground: AppColors.navy,
              onPressed: onRemoveAds,
            ),
          const SizedBox(width: 2),
          IconPillButton(
            icon: LucideIcons.bell,
            tooltip: 'Notificações',
            foreground: onSurface,
            onPressed: onNotifications,
          ),
          IconPillButton(
            icon: isDark ? LucideIcons.sun : LucideIcons.moon,
            tooltip: 'Tema',
            foreground: onSurface,
            onPressed: onToggleTheme,
          ),
        ],
      ),
    );
  }
}
