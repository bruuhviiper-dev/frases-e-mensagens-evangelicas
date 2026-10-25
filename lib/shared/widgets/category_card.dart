import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/category_style.dart';

/// Card de categoria: gradiente próprio + camadas temáticas (brilho de luz,
/// marca d'água do ícone e scrim pra contraste), chip de ícone (sup. esq.),
/// seta (sup. dir.) e nome + "N frases" (inf. esq.).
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
    const white18 = Color(0x2EFFFFFF);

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
                  // Brilho de luz (celestial) no canto superior esquerdo.
                  Positioned(
                    left: -36,
                    top: -40,
                    child: _glow(140, const Color(0x33FFFFFF)),
                  ),
                  // Marca d'água do ícone (grande, cortada no canto inferior dir.)
                  Positioned(
                    right: -16,
                    bottom: -18,
                    child: Icon(style.icon,
                        size: 104, color: const Color(0x22FFFFFF)),
                  ),
                  // Scrim sutil embaixo p/ contraste do texto (4.5:1).
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.center,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.16),
                          ],
                        ),
                      ),
                    ),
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
                                borderRadius:
                                    BorderRadius.circular(AppRadii.iconChip),
                                border: Border.all(
                                    color: const Color(0x33FFFFFF)),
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

  Widget _glow(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      );
}
