import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_spacing.dart';
import 'app_text_styles.dart';

/// Tema do app (Material 3), claro e escuro, a partir dos tokens.
/// Marca fixa navy + gold. O parâmetro [accent] é mantido por compatibilidade
/// com o call-site antigo, mas a marca é sempre navy/gold (design system novo).
class AppTheme {
  AppTheme._();

  static ThemeData light([Color? accent]) => _build(Brightness.light);
  static ThemeData dark([Color? accent]) => _build(Brightness.dark);

  static ThemeData _build(Brightness b) {
    final isLight = b == Brightness.light;
    final bg = isLight ? AppColors.background : AppColors.dBackground;
    final surface = isLight ? AppColors.surface : AppColors.dSurface;
    final textPrimary =
        isLight ? AppColors.textPrimary : AppColors.dTextPrimary;
    final textMuted = isLight ? AppColors.textMuted : AppColors.dTextMuted;
    final border = isLight ? AppColors.border : AppColors.dBorder;

    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.navy,
      brightness: b,
    ).copyWith(
      primary: AppColors.navy,
      onPrimary: Colors.white,
      secondary: AppColors.gold,
      onSecondary: AppColors.navy,
      surface: surface,
      onSurface: textPrimary,
      outline: border,
    );

    final textTheme = TextTheme(
      titleLarge: AppTextStyles.barTitle.copyWith(color: textPrimary),
      titleMedium: AppTextStyles.sectionTitle.copyWith(color: textPrimary),
      bodyLarge: AppTextStyles.body.copyWith(color: textPrimary),
      bodyMedium: AppTextStyles.body.copyWith(color: textPrimary),
      bodySmall: AppTextStyles.caption.copyWith(color: textMuted),
      labelLarge: AppTextStyles.button.copyWith(color: textPrimary),
      labelMedium: AppTextStyles.navInactive.copyWith(color: textMuted),
      labelSmall: AppTextStyles.overline.copyWith(color: textMuted),
    );

    final pill = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadii.pill),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      canvasColor: surface,
      dividerColor: border,
      textTheme: textTheme,
      iconTheme: IconThemeData(color: textPrimary),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.barTitle.copyWith(color: textPrimary),
        iconTheme: IconThemeData(color: textPrimary),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.navy,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, AppSpacing.minTouch + 4),
          shape: pill,
          textStyle: AppTextStyles.button,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: textPrimary,
          minimumSize: const Size(0, AppSpacing.minTouch + 4),
          side: BorderSide(color: border),
          shape: pill,
          textStyle: AppTextStyles.button,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.navyLight,
          textStyle: AppTextStyles.button,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: isLight ? AppColors.navy : AppColors.dSurface,
        contentTextStyle:
            AppTextStyles.body.copyWith(color: Colors.white),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadii.sheet)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.sheet),
        ),
      ),
    );
  }
}
