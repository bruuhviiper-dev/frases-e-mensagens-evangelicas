import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../data/app_info.dart';
import '../data/greeting_generator.dart';
import '../services/app_state.dart';
import '../shared/widgets/buttons.dart';
import '../widgets/banner_ad.dart';
import '../widgets/share_helper.dart';

/// Lista "infinita" de frases geradas (offline). Banner único no rodapé.
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final isLight = Theme.of(context).brightness == Brightness.light;
    final surface = isLight ? AppColors.surface : AppColors.dSurface;
    final border = isLight ? AppColors.border : AppColors.dBorder;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final msgCount = GreetingGenerator.total;

    return Scaffold(
      appBar: AppBar(title: const Text('Frases Evangélicas')),
      bottomNavigationBar: const BannerPlaceholder(),
      body: ListView.builder(
        padding: EdgeInsets.fromLTRB(AppSpacing.screenPadding, 12,
            AppSpacing.screenPadding, 24 + MediaQuery.of(context).viewPadding.bottom),
        itemCount: msgCount,
        itemBuilder: (context, i) {
          final text = state.personalize(GreetingGenerator.byIndex(i));
          final share =
              '$text\n\n✝️ ${AppInfo.appName}\n${AppInfo.shareFooter}';
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.cardGap),
            decoration: BoxDecoration(
              color: surface,
              borderRadius: BorderRadius.circular(AppRadii.categoryCard),
              border: Border.all(color: border),
            ),
            padding: const EdgeInsets.fromLTRB(16, 16, 10, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text,
                    style: AppTextStyles.verseBody.copyWith(color: onSurface)),
                const SizedBox(height: AppSpacing.x1),
                Row(
                  children: [
                    Text('#${i + 1}',
                        style: AppTextStyles.caption.copyWith(
                            color: AppColors.navyLight,
                            fontWeight: FontWeight.w700)),
                    const Spacer(),
                    IconPillButton(
                      icon: LucideIcons.pencil,
                      tooltip: 'Editar frase',
                      foreground: AppColors.textMuted,
                      onPressed: () => _edit(context, text),
                    ),
                    IconPillButton(
                      icon: LucideIcons.copy,
                      tooltip: 'Copiar frase',
                      foreground: AppColors.textMuted,
                      onPressed: () async {
                        await ShareHelper.copy(share);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Copiado!')),
                          );
                        }
                      },
                    ),
                    IconPillButton(
                      icon: LucideIcons.share2,
                      tooltip: 'Compartilhar frase',
                      foreground: AppColors.navy,
                      onPressed: () => ShareHelper.share(share),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _edit(BuildContext context, String initial) {
    final c = TextEditingController(text: initial);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(AppSpacing.screenPadding, 0,
            AppSpacing.screenPadding, MediaQuery.of(ctx).viewInsets.bottom + 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('Editar frase',
                  style: AppTextStyles.sectionTitle.copyWith(
                      color: Theme.of(ctx).colorScheme.onSurface)),
            ),
            TextField(
              controller: c,
              maxLines: 5,
              minLines: 3,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.button),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: SecondaryButton(
                    label: 'Copiar',
                    icon: LucideIcons.copy,
                    onPressed: () async {
                      await ShareHelper.copy(c.text.trim());
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: PrimaryButton(
                    label: 'Compartilhar',
                    icon: LucideIcons.share2,
                    onPressed: () {
                      Navigator.pop(ctx);
                      ShareHelper.share(c.text.trim());
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
