import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../data/models.dart';
import '../screens/create_screen.dart';
import '../services/app_state.dart';
import '../services/rate_prompt.dart';
import '../shared/widgets/buttons.dart';
import 'share_helper.dart';

/// Cartão de uma frase na lista: surface + borda, frase em Lora e ações
/// (favoritar, editar, criar imagem, copiar, compartilhar) em botões de 44px.
class VerseTile extends StatelessWidget {
  const VerseTile({super.key, required this.verse});

  final Verse verse;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final fav = state.isFavorite(verse.id);
    final isLight = Theme.of(context).brightness == Brightness.light;
    final surface = isLight ? AppColors.surface : AppColors.dSurface;
    final border = isLight ? AppColors.border : AppColors.dBorder;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    final shownText = state.personalize(verse.text);
    final shareText = state.personalize(verse.shareText);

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
          Text(shownText,
              style: AppTextStyles.verseBody.copyWith(color: onSurface)),
          if (verse.reference.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.x2),
            Text(verse.reference,
                style: AppTextStyles.caption.copyWith(
                    color: AppColors.navyLight, fontWeight: FontWeight.w700)),
          ],
          const SizedBox(height: AppSpacing.x1),
          Row(
            children: [
              IconPillButton(
                icon: fav ? LucideIcons.heartHandshake : LucideIcons.heart,
                tooltip: fav ? 'Remover dos favoritos' : 'Favoritar',
                foreground:
                    fav ? const Color(0xFFE11D48) : AppColors.textMuted,
                onPressed: () {
                  final wasFav = context.read<AppState>().isFavorite(verse.id);
                  context.read<AppState>().toggleFavorite(verse.id);
                  if (!wasFav) RatePrompt.registerPositiveAction(context: context);
                },
              ),
              IconPillButton(
                icon: LucideIcons.pencil,
                tooltip: 'Editar frase',
                foreground: AppColors.textMuted,
                onPressed: () => _edit(context, shownText),
              ),
              IconPillButton(
                icon: LucideIcons.image,
                tooltip: 'Criar imagem',
                foreground: AppColors.textMuted,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CreateScreen(initialText: shownText),
                  ),
                ),
              ),
              IconPillButton(
                icon: LucideIcons.copy,
                tooltip: 'Copiar frase',
                foreground: AppColors.textMuted,
                onPressed: () async {
                  await ShareHelper.copy(shareText);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Mensagem copiada!')),
                    );
                  }
                },
              ),
              const Spacer(),
              IconPillButton(
                icon: LucideIcons.share2,
                tooltip: 'Compartilhar frase',
                foreground: AppColors.navy,
                onPressed: () {
                  RatePrompt.registerPositiveAction(context: context);
                  _shareSheet(context, shownText, shareText);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Bottom sheet de compartilhamento: texto ou imagem via editor.
  void _shareSheet(BuildContext context, String shownText, String shareText) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 4),
              child: Text(
                'Compartilhar mensagem',
                style: AppTextStyles.sectionTitle.copyWith(
                    color: Theme.of(ctx).colorScheme.onSurface),
              ),
            ),
            ListTile(
              leading: Icon(LucideIcons.image, color: AppColors.navy),
              title: const Text('Compartilhar como imagem'),
              subtitle: const Text('Crie um cartão personalizado'),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (_) => CreateScreen(initialText: shownText),
                ));
              },
            ),
            ListTile(
              leading: const Icon(Icons.share_rounded),
              title: const Text('Compartilhar texto'),
              onTap: () {
                Navigator.pop(ctx);
                ShareHelper.share(shareText);
              },
            ),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }

  /// Editar a mensagem (ex.: pôr o nome) antes de copiar/compartilhar.
  void _edit(BuildContext context, String initial) {
    final c = TextEditingController(text: initial);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
            AppSpacing.screenPadding,
            0,
            AppSpacing.screenPadding,
            MediaQuery.of(ctx).viewInsets.bottom + 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text('Editar mensagem',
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
