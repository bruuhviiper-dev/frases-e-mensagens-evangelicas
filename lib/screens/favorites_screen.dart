import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../data/verses.dart';
import '../services/app_state.dart';
import '../widgets/verse_tile.dart';

/// Frases favoritadas pelo usuário (salvas localmente).
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final favs = VerseData.all.where((v) => state.isFavorite(v.id)).toList();
    final onSurface = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenPadding, 12, AppSpacing.screenPadding, 8),
              child: Text('Favoritos',
                  style: AppTextStyles.barTitle.copyWith(color: onSurface)),
            ),
            Expanded(
              child: favs.isEmpty
                  ? _Empty()
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                          AppSpacing.screenPadding,
                          4,
                          AppSpacing.screenPadding,
                          24),
                      itemCount: favs.length,
                      itemBuilder: (context, i) => VerseTile(verse: favs[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final muted =
        Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(LucideIcons.heart, size: 52, color: muted),
            const SizedBox(height: 12),
            Text('Nenhum favorito ainda',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 4),
            Text('Toque no coração em uma frase para salvá-la aqui.',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption.copyWith(color: muted)),
          ],
        ),
      ),
    );
  }
}
