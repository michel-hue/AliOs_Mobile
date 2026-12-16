import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import 'ali_icon.dart';

/// Bouton pilule de la maquette.
class PillButton extends StatelessWidget {
  const PillButton(
    this.label, {
    super.key,
    required this.onTap,
    this.height = 56,
    this.background = AppColors.primary,
    this.foreground = AppColors.surface,
    this.border,
    this.fontSize = 16,
    this.weight = 600,
    this.icon,
    this.padding = EdgeInsets.zero,
  });

  final String label;

  /// `null` désactive le bouton (son apparence ne change pas).
  final VoidCallback? onTap;
  final double height;
  final Color background;
  final Color foreground;
  final BorderSide? border;
  final double fontSize;
  final int weight;
  final AliIcons? icon;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      child: Material(
        color: background,
        shape: StadiumBorder(side: border ?? BorderSide.none),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: height,
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [
                if (icon != null)
                  AliIcon(icon!, strokeWidth: 2, color: foreground),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppText.inter(
                      fontSize,
                      weight: weight,
                      color: foreground,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Bouton rond (retour, fermer, notifications…).
class CircleIconButton extends StatelessWidget {
  const CircleIconButton(
    this.icon, {
    super.key,
    required this.label,
    required this.onTap,
    this.bordered = true,
    this.color = AppColors.primary,
    this.showBadge = false,
  });

  final AliIcons icon;

  /// Libellé d'accessibilité.
  final String label;
  final VoidCallback onTap;
  final bool bordered;
  final Color color;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    // 44 px de contenu + 1 px de bordure de chaque côté.
    final size = bordered ? 46.0 : 44.0;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: AppColors.surface,
        shape: CircleBorder(
          side: bordered
              ? const BorderSide(color: AppColors.divider)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox.square(
            dimension: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                AliIcon(icon, color: color),
                if (showBadge)
                  const Positioned(
                    top: 11,
                    right: 12,
                    child: CircleAvatar(
                      radius: 4,
                      backgroundColor: AppColors.badge,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Lien texte souligné.
class TextLink extends StatelessWidget {
  const TextLink(
    this.label, {
    super.key,
    required this.onTap,
    this.fontSize = 13,
    this.weight = 600,
    this.color = AppColors.primary,
    this.height,
    this.alignment = Alignment.center,
  });

  final String label;
  final VoidCallback onTap;
  final double fontSize;
  final int weight;
  final Color color;

  /// Hauteur de la zone tactile ; `null` = hauteur du texte.
  final double? height;

  /// Position du texte dans la zone tactile.
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label,
      style: AppText.inter(
        fontSize,
        weight: weight,
        color: color,
        underline: true,
      ),
    );
    return Semantics(
      link: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: height == null
            ? text
            : SizedBox(
                height: height,
                child: Align(
                  alignment: alignment,
                  widthFactor: 1,
                  child: text,
                ),
              ),
      ),
    );
  }
}

/// Revient à l'écran précédent, ou ouvre [fallback] si la pile est vide.
void goBack(BuildContext context, String fallback) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
  } else {
    navigator.pushReplacementNamed(fallback);
  }
}
