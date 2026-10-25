import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../core/theme/app_gradients.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/category_style.dart';
import '../data/models.dart';
import '../shared/widgets/buttons.dart';
import '../widgets/verse_tile.dart';

/// Lista de frases de uma categoria, com cabeçalho no gradiente da categoria.
class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key, required this.category});

  final VerseCategory category;

  @override
  Widget build(BuildContext context) {
    final style = categoryStyle(category.id, 0);
    return Scaffold(
      body: Column(
        children: [
          // Cabeçalho em gradiente.
          Container(
            decoration: BoxDecoration(
              gradient: AppGradients.of(style.gradient),
              borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(AppRadii.verseCard)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.x3, 8, AppSpacing.screenPadding, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconPillButton(
                      icon: LucideIcons.arrowLeft,
                      tooltip: 'Voltar',
                      foreground: Colors.white,
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0x2EFFFFFF),
                            borderRadius:
                                BorderRadius.circular(AppRadii.iconChip),
                            border:
                                Border.all(color: const Color(0x33FFFFFF)),
                          ),
                          child: Icon(style.icon,
                              size: 24, color: Colors.white),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(category.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.barTitle
                                      .copyWith(color: Colors.white)),
                              Text('${category.verses.length} frases',
                                  style: AppTextStyles.caption.copyWith(
                                      color: Colors.white
                                          .withValues(alpha: 0.85))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 16,
                  AppSpacing.screenPadding, 24),
              itemCount: category.verses.length,
              itemBuilder: (context, i) =>
                  VerseTile(verse: category.verses[i]),
            ),
          ),
        ],
      ),
    );
  }
}
