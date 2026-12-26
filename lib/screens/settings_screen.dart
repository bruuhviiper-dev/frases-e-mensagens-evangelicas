import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../data/app_info.dart';
import '../services/app_state.dart';
import '../services/notification_service.dart';
import '../services/rate_prompt.dart';

/// Configura o lembrete diário (notificação) + ações de app.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final time = TimeOfDay(hour: state.reminderHour, minute: state.reminderMin);
    final hint = Theme.of(context).hintColor;

    return Scaffold(
      appBar: AppBar(title: const Text('Lembrete diário')),
      body: ListView(
        children: [
          SwitchListTile(
            secondary: const Icon(LucideIcons.bell, color: AppColors.navy),
            title: Text('Frase do dia', style: AppTextStyles.body),
            subtitle: Text(
                'Receba uma frase todo dia no horário escolhido',
                style: AppTextStyles.caption),
            value: state.reminderOn,
            onChanged: (v) async {
              final st = context.read<AppState>();
              if (v) {
                final ok =
                    await NotificationService.instance.requestPermission();
                if (!ok) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text(
                            'Ative a permissão de notificações pra usar')));
                  }
                  return;
                }
                await NotificationService.instance
                    .scheduleDaily(st.reminderHour, st.reminderMin);
              } else {
                await NotificationService.instance.cancelDaily();
              }
              st.setReminder(on: v);
            },
          ),
          const Divider(height: 1),
          ListTile(
            enabled: state.reminderOn,
            leading: const Icon(LucideIcons.clock, color: AppColors.navy),
            title: Text('Horário do lembrete', style: AppTextStyles.body),
            subtitle: Text(time.format(context), style: AppTextStyles.caption),
            trailing: Icon(LucideIcons.chevronRight, size: 18, color: hint),
            onTap: () async {
              final picked =
                  await showTimePicker(context: context, initialTime: time);
              if (picked == null || !context.mounted) return;
              context.read<AppState>().setReminder(
                  on: true, hour: picked.hour, minute: picked.minute);
              await NotificationService.instance
                  .scheduleDaily(picked.hour, picked.minute);
            },
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              'A notificação chega uma vez por dia com uma frase nova.',
              style: AppTextStyles.caption.copyWith(color: hint),
            ),
          ),
          const Divider(height: 8),
          ListTile(
            leading: const Icon(LucideIcons.star, color: AppColors.gold),
            title: Text('Avaliar na Play Store', style: AppTextStyles.body),
            subtitle:
                Text('Sua nota ajuda muito', style: AppTextStyles.caption),
            onTap: () => RatePrompt.openReview(),
          ),
          ListTile(
            leading: const Icon(LucideIcons.share2, color: AppColors.navy),
            title: Text('Compartilhar o app', style: AppTextStyles.body),
            onTap: () => SharePlus.instance.share(ShareParams(
                text: 'Conheça o ${AppInfo.appName}! ${AppInfo.playUrl}')),
          ),
          ListTile(
            leading: const Icon(LucideIcons.layoutGrid, color: AppColors.navy),
            title: Text('Outros apps', style: AppTextStyles.body),
            subtitle:
                Text('Veja todos os nossos apps', style: AppTextStyles.caption),
            onTap: () => _open(AppInfo.devUrl),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text('por ${AppInfo.developer}',
                style: AppTextStyles.caption.copyWith(color: hint)),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
