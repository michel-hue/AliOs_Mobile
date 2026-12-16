import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text.dart';

/// Thème Material 3 (clair) de la maquette mobile AliOs.
///
/// Les composants de la maquette (boutons pilule, champs, cartes…) vivent dans
/// `lib/widgets/` ; le thème ne couvre que ce que Material affiche lui-même.
ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.surface,
      secondary: AppColors.lime,
      onSecondary: AppColors.primary,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
      onError: AppColors.surface,
    ),
    textTheme: TextTheme(
      titleLarge: AppText.fraunces(28),
      bodyLarge: AppText.inter(16),
      bodyMedium: AppText.inter(14),
      bodySmall: AppText.muted(12),
      labelLarge: AppText.inter(14, weight: 600),
    ),
    textSelectionTheme: const TextSelectionThemeData(
      cursorColor: AppColors.primary,
      selectionHandleColor: AppColors.primary,
      selectionColor: AppColors.greenPaleBorder,
    ),
    popupMenuTheme: PopupMenuThemeData(
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: AppColors.divider),
      ),
    ),
  );
}
