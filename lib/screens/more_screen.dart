import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../data/app_info.dart';
import '../services/rate_prompt.dart';
import 'settings_screen.dart';

/// Aba "Mais": avaliar, compartilhar, lembrete/notificações e o perfil da
/// desenvolvedora no Play (todos os apps da Phantom Tecnologia).
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final onSurface = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding, 12, AppSpacing.screenPadding, 4),
              child: Text('Mais',
                  style: AppTextStyles.barTitle.copyWith(color: onSurface)),
            ),
            _Tile(
              icon: LucideIcons.star,
              iconColor: AppColors.gold,
              title: 'Avaliar na Play Store',
              subtitle: 'Sua nota ajuda muito',
              onTap: () => RatePrompt.openReview(),
            ),
            _Tile(
              icon: LucideIcons.bell,
              title: 'Lembrete e notificações',
              subtitle: 'Ative a frase do dia no horário que quiser',
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
            _Tile(
              icon: LucideIcons.share2,
              title: 'Compartilhar o app',
              subtitle: 'Indique para os amigos',
              onTap: () => Share.share(
                  'Conheça o ${AppInfo.appName}! ${AppInfo.playUrl}'),
            ),
            const Divider(height: 8),
            _Tile(
              icon: LucideIcons.layoutGrid,
              title: 'Mais apps da Phantom Tecnologia',
              subtitle: 'Veja todos os nossos apps na Play Store',
              trailing: LucideIcons.externalLink,
              onTap: () => _open(AppInfo.devUrl),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text('por ${AppInfo.developer}',
                  style: AppTextStyles.caption
                      .copyWith(color: Theme.of(context).hintColor)),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.iconColor,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final IconData? trailing;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: iconColor ?? AppColors.navy),
      title: Text(title, style: AppTextStyles.body),
      subtitle: Text(subtitle, style: AppTextStyles.caption),
      trailing: trailing != null
          ? Icon(trailing, size: 18, color: Theme.of(context).hintColor)
          : null,
      onTap: onTap,
    );
  }
}
