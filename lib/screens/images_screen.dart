import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../core/theme/app_gradients.dart';
import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../data/story_backgrounds.dart';
import '../data/verses.dart';
import 'create_screen.dart';

/// Galeria "Frases com Imagens": cards já montados (frase sobre um fundo
/// evangélico). Tocar abre o Editor já com a frase + fundo pra editar/compartilhar.
class ImagesScreen extends StatelessWidget {
  const ImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final frases = VerseData.freeVerses;
    final bgs = StoryBg.all;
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
              child: Text('Frases com Imagens',
                  style: AppTextStyles.barTitle.copyWith(color: onSurface)),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(AppSpacing.screenPadding, 0,
                    AppSpacing.screenPadding, 24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: AppSpacing.cardGap,
                  crossAxisSpacing: AppSpacing.cardGap,
                  childAspectRatio: 0.72,
                ),
                itemCount: frases.length,
                itemBuilder: (context, i) {
                  final frase = frases[i];
                  final bgIndex = i % bgs.length;
                  final bg = bgs[bgIndex];
                  return Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadii.categoryCard),
                    clipBehavior: Clip.antiAlias,
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient:
                            bg.isImage ? null : AppGradients.of(bg.colors),
                        image: bg.isImage
                            ? DecorationImage(
                                image: AssetImage(bg.asset!), fit: BoxFit.cover)
                            : null,
                        borderRadius:
                            BorderRadius.circular(AppRadii.categoryCard),
                      ),
                      child: InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => CreateScreen(
                                initialText: frase.text, initialBg: bgIndex),
                          ),
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  frase.text,
                                  textAlign: TextAlign.center,
                                  maxLines: 6,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.lora(
                                    color: Colors.white,
                                    fontSize: 15,
                                    height: 1.4,
                                    fontWeight: FontWeight.w600,
                                    shadows: const [
                                      Shadow(
                                          color: Colors.black45,
                                          blurRadius: 8,
                                          offset: Offset(0, 2)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const Positioned(
                              bottom: 8,
                              right: 10,
                              child: Row(
                                children: [
                                  Icon(LucideIcons.pencil,
                                      color: Colors.white70, size: 13),
                                  SizedBox(width: 4),
                                  Text('editar',
                                      style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
