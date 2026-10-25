import 'package:flutter/material.dart';

import '../../core/theme/app_spacing.dart';
import '../../data/models.dart';
import 'category_card.dart';

/// Grade de categorias: 2 colunas iguais, cards de 120 de altura, gap 12.
/// Não rola sozinha (embute em Column/ListView da tela).
class CategoryGrid extends StatelessWidget {
  const CategoryGrid({
    super.key,
    required this.categories,
    required this.onTap,
  });

  final List<VerseCategory> categories;
  final void Function(VerseCategory category, int index) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: categories.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.cardGap,
        crossAxisSpacing: AppSpacing.cardGap,
        mainAxisExtent: AppSpacing.categoryCardHeight,
      ),
      itemBuilder: (context, i) {
        final c = categories[i];
        return CategoryCard(
          id: c.id,
          name: c.name,
          count: c.verses.length,
          index: i,
          onTap: () => onTap(c, i),
        );
      },
    );
  }
}
