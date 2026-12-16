import 'package:flutter/material.dart';

/// Palette de la maquette mobile AliOs (valeurs relevées dans la source).
class AppColors {
  AppColors._();

  // --- Fond et surfaces ---
  static const Color background = Color(0xFFF8F8F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color divider = Color(0xFFE8EAE5);

  // --- Marque ---
  static const Color primary = Color(0xFF073B16);
  static const Color primaryLight = Color(0xFF1F5A2B);
  static const Color lime = Color(0xFFC7FF45);

  /// Texte secondaire posé sur [primary].
  static const Color onPrimaryMuted = Color(0xFFB8D3BD);

  // --- Texte ---
  static const Color textPrimary = Color(0xFF171A16);
  static const Color textSecondary = Color(0xFF566052);
  static const Color textHint = Color(0xFF757575);

  // --- Teintes de cartes, pastilles et bandeaux ---
  static const Color greenSoft = Color(0xFFE6F0D5);
  static const Color greenPale = Color(0xFFF2F9E0);
  static const Color greenPaleBorder = Color(0xFFD5E8B0);
  static const Color amberSoft = Color(0xFFFFF0C9);
  static const Color amberText = Color(0xFF6B4A00);
  static const Color blueSoft = Color(0xFFDCEBFF);
  static const Color blueText = Color(0xFF0F3B73);
  static const Color dangerSoft = Color(0xFFF6DADA);
  static const Color dangerText = Color(0xFF7A1F1F);

  // --- États ---
  static const Color error = Color(0xFFB3261E);
  static const Color badge = Color(0xFFE5484D);
  static const Color controlBorder = Color(0xFF767676);

  // --- Statuts des modèles ---
  static const Color statusPending = Color(0xFFF5A623);
  static const Color statusPickedUp = lime;
  static const Color statusCompleted = textSecondary;
  static const Color statusRequested = primaryLight;
  static const Color statusConfirmed = lime;
  static const Color statusCancelled = error;
}
