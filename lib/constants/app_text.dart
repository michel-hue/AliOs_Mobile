import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Styles de texte de la maquette : Fraunces pour les titres, Inter pour le reste.
///
/// Les deux polices sont variables : la graisse est fixée explicitement sur
/// l'axe `wght`. L'interlignage est réparti comme en CSS (moitié haut / bas).
class AppText {
  AppText._();

  static TextStyle inter(
    double size, {
    int weight = 400,
    Color color = AppColors.textPrimary,
    double? height,
    bool underline = false,
  }) =>
      _style('Inter', size, weight, color, height).copyWith(
        decoration: underline ? TextDecoration.underline : TextDecoration.none,
        decorationColor: color,
      );

  static TextStyle fraunces(
    double size, {
    int weight = 500,
    Color color = AppColors.textPrimary,
    double? height,
    bool italic = false,
  }) =>
      _style('Fraunces', size, weight, color, height).copyWith(
        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
      );

  /// Petit texte gris secondaire, omniprésent dans la maquette.
  static TextStyle muted(double size, {double? height}) =>
      inter(size, color: AppColors.textSecondary, height: height);

  static TextStyle _style(
    String family,
    double size,
    int weight,
    Color color,
    double? height,
  ) =>
      TextStyle(
        // Sans héritage : Material imposerait sinon son propre interligne
        // aux styles qui gardent celui de la police (height == null).
        inherit: false,
        textBaseline: TextBaseline.alphabetic,
        fontFamily: family,
        fontSize: size,
        fontWeight: FontWeight.values[weight ~/ 100 - 1],
        fontVariations: [FontVariation('wght', weight.toDouble())],
        color: color,
        height: height,
        letterSpacing: 0,
        leadingDistribution: TextLeadingDistribution.even,
      );
}
