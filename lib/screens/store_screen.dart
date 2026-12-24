import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_colors.dart';
import '../core/theme/app_gradients.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../services/ads_service.dart';
import '../services/app_state.dart';
import '../services/purchase_service.dart';
import '../services/store_products.dart';

/// Loja enxuta: o único produto é "Remover anúncios" (compra única). Além de
/// tirar os anúncios, libera o editor completo (fontes, cores, formatos, sua
/// foto, assinatura, salvar em HD) e remove a marca d'água — para sempre. O
/// conteúdo (temas, categorias, fundos) é sempre grátis; o usuário grátis
/// também libera o editor por 24h assistindo a um vídeo.
class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  Future<void> _buy(BuildContext context, String id) async {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Processando…')));
    final res = await PurchaseService.instance.buy(id);
    if (!context.mounted) return;
    final msg = res == PurchaseResult.success
        ? 'Tudo certo! Anúncios removidos. 🎉'
        : 'Não foi possível concluir a compra.';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final removed = state.adsRemoved;
    final price = PurchaseService.instance.priceOf(StoreProducts.removeAds.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Remover anúncios')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 20,
            AppSpacing.screenPadding, 28),
        children: [
          // Hero
          Container(
            padding: const EdgeInsets.all(AppSpacing.x6),
            decoration: BoxDecoration(
              gradient: AppGradients.of(
                  removed ? AppGradients.esperanca : AppGradients.verseOfDay),
              borderRadius: BorderRadius.circular(AppRadii.verseCard),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.onGradientSurface,
                    borderRadius: BorderRadius.circular(AppRadii.iconChip),
                  ),
                  child: Icon(removed ? LucideIcons.check : LucideIcons.ban,
                      color: Colors.white, size: 26),
                ),
                const SizedBox(height: 14),
                Text(
                    removed
                        ? 'Você já removeu os anúncios!'
                        : 'Use o app sem anúncios',
                    style: AppTextStyles.verseHighlight
                        .copyWith(color: Colors.white, fontSize: 24)),
                const SizedBox(height: 8),
                Text(
                    removed
                        ? 'Que Deus te abençoe pelo apoio 🙏 Aproveite tudo sem interrupções.'
                        : 'Pagamento único, para sempre. Remove os anúncios e libera o editor completo, sem marca d\'água.',
                    style: AppTextStyles.body
                        .copyWith(color: Colors.white.withValues(alpha: 0.9))),
                if (!removed) ...[
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        foregroundColor: AppColors.navy,
                        minimumSize: const Size(0, 52),
                      ),
                      onPressed: () =>
                          _buy(context, StoreProducts.removeAds.id),
                      child: Text(
                          price.isEmpty
                              ? 'Remover anúncios'
                              : 'Remover anúncios  •  $price'),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (!removed)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () async {
                  final ctx = context;
                  final shown = await AdsService.instance.showRewarded(
                      () => ctx.read<AppState>()
                          .grantTemporaryPro(const Duration(hours: 24)));
                  if (!ctx.mounted) return;
                  ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                      content: Text(shown
                          ? '24h sem anúncios desbloqueadas! 🎉'
                          : 'Vídeo ainda carregando…')));
                  if (shown && ctx.mounted) Navigator.of(ctx).pop();
                },
                icon: const Icon(Icons.play_circle_outline_rounded),
                label: const Text('Ver vídeo — 24h sem anúncios'),
              ),
            ),
          const SizedBox(height: 20),
          const _FreeBadge(),
        ],
      ),
    );
  }
}

/// Reforça que tudo o mais é grátis (evita a sensação de "app pago").
class _FreeBadge extends StatelessWidget {
  const _FreeBadge();

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final surface = isLight ? AppColors.surface : AppColors.dSurface;
    final border = isLight ? AppColors.border : AppColors.dBorder;
    final onSurface = Theme.of(context).colorScheme.onSurface;
    const items = [
      (LucideIcons.palette, 'Todos os temas grátis'),
      (LucideIcons.folderOpen, 'Todas as categorias liberadas'),
      (LucideIcons.image, 'Fundos, texturas e fotos reais'),
      (LucideIcons.share2, 'Criar e compartilhar à vontade'),
    ];
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(AppRadii.categoryCard),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('TUDO ISTO É GRÁTIS',
              style: AppTextStyles.overline
                  .copyWith(color: AppColors.navyLight)),
          const SizedBox(height: 12),
          for (final it in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Icon(it.$1, size: 20, color: AppColors.navy),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(it.$2,
                        style: AppTextStyles.body.copyWith(color: onSurface)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
