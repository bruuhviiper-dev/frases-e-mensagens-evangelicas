import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class NavItemData {
  const NavItemData(this.icon, this.label);
  final IconData icon;
  final String label;
}

/// Navegação inferior: 5 abas, altura 72, fundo surface, borda superior 1px,
/// aba ativa com pílula 56×32 (navPill) e ícone/rótulo em navy.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const items = [
    NavItemData(LucideIcons.home, 'Início'),
    NavItemData(LucideIcons.image, 'Imagens'),
    NavItemData(LucideIcons.plusCircle, 'Criar'),
    NavItemData(LucideIcons.heart, 'Favoritos'),
    NavItemData(LucideIcons.menu, 'Mais'),
  ];

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final surface = isLight ? AppColors.surface : AppColors.dSurface;
    final border = isLight ? AppColors.border : AppColors.dBorder;
    final pill = isLight ? AppColors.navPill : AppColors.dNavPill;
    final active = isLight ? AppColors.navy : AppColors.gold;
    final muted = isLight ? AppColors.textMuted : AppColors.dTextMuted;

    return Container(
      decoration: BoxDecoration(
        color: surface,
        border: Border(top: BorderSide(color: border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _Tab(
                    data: items[i],
                    selected: i == currentIndex,
                    pill: pill,
                    active: active,
                    muted: muted,
                    showBadge: i == 4,
                    onTap: () => onTap(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  const _Tab({
    required this.data,
    required this.selected,
    required this.pill,
    required this.active,
    required this.muted,
    required this.onTap,
    this.showBadge = false,
  });

  final NavItemData data;
  final bool selected;
  final Color pill, active, muted;
  final VoidCallback onTap;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final color = selected ? active : muted;
    return Semantics(
      button: true,
      selected: selected,
      label: data.label,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 56,
              height: 32,
              decoration: BoxDecoration(
                color: selected ? pill : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: showBadge
                  ? Badge(
                      backgroundColor: const Color(0xFF0D9488),
                      smallSize: 8,
                      child: Icon(data.icon, size: 20, color: color),
                    )
                  : Icon(data.icon, size: 20, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              data.label,
              style: (selected
                      ? AppTextStyles.navActive
                      : AppTextStyles.navInactive)
                  .copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}
