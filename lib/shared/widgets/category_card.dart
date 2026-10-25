import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/category_style.dart';

/// Card de categoria: gradiente próprio, chip de ícone (sup. esq.), seta
/// (sup. dir.), nome + "N frases" (inf. esq.) e ícone grande como marca
/// d'água cortado no canto inferior direito.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.id,
    required this.name,
    required this.count,
    required this.index,
    required this.onTap,
  });

  final String id;
  final String name;
  final int count;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = categoryStyle(id, index);
    const white18 = Color(0x2EFFFFFF); // branco ~18%
    const white14 = Color(0x24FFFFFF); // branco ~14% (marca d'água)

    return Semantics(
      button: true,
      label: '$name, $count frases',
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.categoryCard),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppGradients.of(style.gradient),
            borderRadius: BorderRadius.circular(AppRadii.categoryCard),
          ),
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              height: AppSpacing.categoryCardHeight,
              child: Stack(
                children: [
                  // Marca d'água
                  Positioned(
                    right: -14,
                    bottom: -14,
                    child: Icon(style.icon, size: 96, color: white14),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: white18,
                                borderRadius: BorderRadius.circular(
                                    AppRadii.iconChip),
                              ),
                              child: Icon(style.icon,
                                  size: 20, color: Colors.white),
                            ),
                            const Spacer(),
                            const Icon(LucideIcons.arrowRight,
                                size: 18, color: Colors.white),
                          ],
                        ),
                        const Spacer(),
                        Text(name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.categoryName
                                .copyWith(color: Colors.white)),
                        const SizedBox(height: 2),
                        Text('$count frases',
                            style: AppTextStyles.caption.copyWith(
                                color: Colors.white.withValues(alpha: 0.85))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
