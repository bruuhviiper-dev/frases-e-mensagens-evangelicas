import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// Botão só-ícone em "chip" arredondado (barra superior, ações de card).
/// Alvo de toque mínimo 44×44 e Semantics obrigatório.
class IconPillButton extends StatelessWidget {
  const IconPillButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.background,
    this.foreground,
    this.size = AppSpacing.minTouch,
    this.radius = AppRadii.iconChip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;
  final Color? background;
  final Color? foreground;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final fg = foreground ?? Theme.of(context).colorScheme.onSurface;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: Material(
          color: background ?? Colors.transparent,
          borderRadius: BorderRadius.circular(radius),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(radius),
            child: SizedBox(
              width: size,
              height: size,
              child: Icon(icon, size: 20, color: fg),
            ),
          ),
        ),
      ),
    );
  }
}

/// Botão primário (navy, pílula) — usa o FilledButtonTheme.
class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key, required this.label, required this.onPressed, this.icon});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    if (icon != null) {
      return FilledButton.icon(
          onPressed: onPressed, icon: Icon(icon, size: 18), label: Text(label));
    }
    return FilledButton(onPressed: onPressed, child: Text(label));
  }
}

/// Botão secundário (contorno, pílula).
class SecondaryButton extends StatelessWidget {
  const SecondaryButton(
      {super.key, required this.label, required this.onPressed, this.icon});
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    if (icon != null) {
      return OutlinedButton.icon(
          onPressed: onPressed, icon: Icon(icon, size: 18), label: Text(label));
    }
    return OutlinedButton(onPressed: onPressed, child: Text(label));
  }
}

/// Pílula clara sobre gradiente (ex.: "Ver mais" no VerseCard) — branco 18%.
class GradientPillButton extends StatelessWidget {
  const GradientPillButton(
      {super.key, required this.label, required this.onPressed, this.icon});
  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.onGradientSurface,
      borderRadius: BorderRadius.circular(AppRadii.pill),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: Colors.white),
                const SizedBox(width: 6),
              ],
              Text(label,
                  style:
                      AppTextStyles.button.copyWith(color: Colors.white)),
            ],
          ),
        ),
      ),
    );
  }
}
