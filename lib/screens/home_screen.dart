import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/theme/app_spacing.dart';
import '../core/theme/app_text_styles.dart';
import '../data/app_info.dart';
import '../data/greeting_generator.dart';
import '../data/verses.dart';
import '../services/app_state.dart';
import '../shared/widgets/app_top_bar.dart';
import '../shared/widgets/category_grid.dart';
import '../shared/widgets/section_header.dart';
import '../shared/widgets/verse_card.dart';
import '../widgets/native_ad.dart';
import '../widgets/share_helper.dart';
import 'category_screen.dart';
import 'messages_screen.dart';
import 'settings_screen.dart';
import 'store_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final text = state.personalize(GreetingGenerator.ofNow());
    final share = '$text\n\n✝️ ${AppInfo.appName}\n${AppInfo.shareFooter}';

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(
              isDark: state.isDark,
              showRemoveAds: !state.adsRemoved,
              onRemoveAds: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const StoreScreen()),
              ),
              onNotifications: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
              onToggleTheme: () => context.read<AppState>().toggleTheme(),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.screenPadding, 4, AppSpacing.screenPadding, 24),
                children: [
                  VerseCard(
                    text: text,
                    onVerMais: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const MessagesScreen()),
                    ),
                    onCopy: () async {
                      await ShareHelper.copy(share);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Frase copiada!')),
                        );
                      }
                    },
                    onShare: () => ShareHelper.share(share),
                  ),
                  const SizedBox(height: AppSpacing.x6),
                  if (!state.adsRemoved) const NativeAdInline(),
                  const SectionHeader(title: 'Categorias'),
                  const SizedBox(height: AppSpacing.x3),
                  CategoryGrid(
                    categories: VerseData.categories,
                    onTap: (c, i) {
                      final locked = state.isCategoryLocked(c.premium);
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => locked
                              ? const StoreScreen()
                              : CategoryScreen(category: c),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.x6),
                  Center(
                    child: Text(
                      'por ${AppInfo.developer}',
                      style: AppTextStyles.caption
                          .copyWith(color: Theme.of(context).hintColor),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
