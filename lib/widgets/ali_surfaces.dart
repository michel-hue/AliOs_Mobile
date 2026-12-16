import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';

/// Carte blanche bordée (ou teintée) de la maquette, cliquable au besoin.
class AliCard extends StatelessWidget {
  const AliCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    this.radius = 20,
    this.color = AppColors.surface,
    this.borderColor = AppColors.divider,
    this.onTap,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final Color color;

  /// `null` = sans bordure.
  final Color? borderColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bordered = borderColor != null;
    return Material(
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: bordered ? BorderSide(color: borderColor!) : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: bordered ? padding + const EdgeInsets.all(1) : padding,
          child: child,
        ),
      ),
    );
  }
}

/// Pastille de statut.
class StatusChip extends StatelessWidget {
  const StatusChip(
    this.label, {
    super.key,
    required this.background,
    required this.foreground,
    this.padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  });

  final String label;
  final Color background;
  final Color foreground;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => DecoratedBox(
        decoration: ShapeDecoration(
          color: background,
          shape: const StadiumBorder(),
        ),
        child: Padding(
          padding: padding,
          child: Text(
            label,
            style: AppText.inter(12, weight: 600, color: foreground),
          ),
        ),
      );
}

/// Tuile de statistique (grand chiffre Fraunces + légende).
class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    required this.label,
    required this.background,
    this.valueColor = AppColors.textPrimary,
    this.labelColor = AppColors.textSecondary,
    this.valueHeight,
  });

  final String value;
  final String label;
  final Color background;
  final Color valueColor;
  final Color labelColor;
  final double? valueHeight;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: AppText.fraunces(28,
                  color: valueColor, height: valueHeight),
            ),
            Text(label, style: AppText.inter(12, color: labelColor)),
          ],
        ),
      );
}

/// Bandeau de confirmation ou d'erreur affiché sous un formulaire.
class StatusBanner extends StatelessWidget {
  const StatusBanner(this.message, {super.key, this.isError = false});

  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) => Semantics(
        liveRegion: true,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isError ? AppColors.dangerSoft : AppColors.greenSoft,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            message,
            style: AppText.inter(
              14,
              color: isError ? AppColors.dangerText : AppColors.primaryLight,
            ),
          ),
        ),
      );
}

/// Onglets segmentés en pilule.
class SegmentedTabs extends StatelessWidget {
  const SegmentedTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.onSelect,
  });

  final List<String> tabs;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(4),
        decoration: const ShapeDecoration(
          color: AppColors.greenSoft,
          shape: StadiumBorder(),
        ),
        child: Row(
          spacing: 4,
          children: [
            for (var i = 0; i < tabs.length; i++)
              Expanded(
                child: Semantics(
                  button: true,
                  selected: i == selected,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onSelect(i),
                    child: Container(
                      height: 44,
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                        color: i == selected
                            ? AppColors.primary
                            : Colors.transparent,
                        shape: const StadiumBorder(),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          tabs[i],
                          style: AppText.inter(
                            13,
                            weight: 600,
                            color: i == selected
                                ? AppColors.lime
                                : AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      );
}

/// Pilule de filtre / catégorie.
class ChoicePill extends StatelessWidget {
  const ChoicePill(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.weight = 400,
    this.horizontalPadding = 14,
    this.selectedBorderColor = AppColors.divider,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int weight;
  final double horizontalPadding;
  final Color selectedBorderColor;

  @override
  Widget build(BuildContext context) => Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? AppColors.primary : AppColors.surface,
          shape: StadiumBorder(
            side: BorderSide(
              color: selected ? selectedBorderColor : AppColors.divider,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              height: 44,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding + 1),
              child: Center(
                widthFactor: 1,
                child: Text(
                  label,
                  style: AppText.inter(
                    13,
                    weight: weight,
                    color: selected ? AppColors.surface : AppColors.textPrimary,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
}
