import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../services/auth_service.dart';
import 'ali_icon.dart';

enum AliTab { accueil, dons, centre, messages, profil }

/// `true` si l'utilisateur connecté est une ONG (donateur par défaut).
bool get isOngSession =>
    AuthService.instance.currentUser?.isBeneficiary ?? false;

/// Écran principal avec la barre de navigation basse de la maquette.
///
/// La barre diffère selon l'espace : donateur (Mes dons, Ajouter) ou
/// ONG (Dons, Réservations).
class TabScaffold extends StatelessWidget {
  const TabScaffold({
    super.key,
    required this.tab,
    required this.ong,
    required this.children,
    this.spacing = 14,
    this.padding = const EdgeInsets.fromLTRB(20, 24, 20, 16),
  });

  final AliTab tab;
  final bool ong;
  final List<Widget> children;
  final double spacing;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final barHeight = _NavBar.barHeight(context);
    return Scaffold(
      // Le bouton « Ajouter » déborde de la barre, au-dessus du contenu.
      extendBody: true,
      bottomNavigationBar: _NavBar(tab: tab, ong: ong),
      body: Padding(
        padding: EdgeInsets.only(bottom: barHeight),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: padding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: spacing,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.tab, required this.ong});

  final AliTab tab;
  final bool ong;

  /// Débord du bouton « Ajouter » au-dessus de la barre.
  static const _overhang = 20.0;

  static double barHeight(BuildContext context) =>
      math.max(88, 60 + MediaQuery.viewPaddingOf(context).bottom);

  String get _home => ong ? '/accueil-ong' : '/accueil-donateur';

  void _open(BuildContext context, AliTab target) {
    if (target == tab) return;
    final navigator = Navigator.of(context);
    if (target == AliTab.accueil) {
      navigator.pushNamedAndRemoveUntil(_home, (_) => false);
      return;
    }
    if (target == AliTab.centre && !ong) {
      navigator.pushNamed('/publier-un-don');
      return;
    }
    final route = switch (target) {
      AliTab.dons => ong ? '/recherche-de-dons' : '/mes-dons',
      AliTab.centre => '/reservations-et-recuperation',
      AliTab.messages => '/messages',
      _ => '/profil',
    };
    // Les onglets ne s'empilent pas : « retour » ramène à l'accueil.
    navigator.pushNamedAndRemoveUntil(route, (r) => r.settings.name == _home);
  }

  @override
  Widget build(BuildContext context) {
    final height = barHeight(context);
    return SizedBox(
      height: height + _overhang,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: height,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
            ),
          ),
          Positioned.fill(
            left: 8,
            right: 8,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _item(context, AliTab.accueil, AliIcons.home, 'Accueil'),
                if (ong) ...[
                  _item(context, AliTab.dons, AliIcons.search, 'Dons'),
                  _item(context, AliTab.centre, AliIcons.bookmark,
                      'Réservations'),
                ] else ...[
                  _item(context, AliTab.dons, AliIcons.box, 'Mes dons'),
                  _add(context),
                ],
                _item(context, AliTab.messages, AliIcons.chat, 'Messages'),
                _item(context, AliTab.profil, AliIcons.profile, 'Profil'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(
      BuildContext context, AliTab target, AliIcons icon, String label) {
    final active = target == tab;
    final color = active ? AppColors.primary : AppColors.textSecondary;
    return Expanded(
      child: Semantics(
        button: true,
        selected: active,
        child: Padding(
          padding: const EdgeInsets.only(top: _overhang),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _open(context, target),
            child: Padding(
              padding: const EdgeInsets.only(top: 11),
              child: Column(
                spacing: 4,
                children: [
                  AliIcon(icon,
                      size: 22, strokeWidth: active ? 2 : 1.8, color: color),
                  _label(label, color, active ? 700 : 400),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _add(BuildContext context) => Expanded(
        child: Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _open(context, AliTab.centre),
            child: Padding(
              padding: const EdgeInsets.only(top: 1),
              child: Column(
                spacing: 4,
                children: [
                  Container(
                    width: 62,
                    height: 62,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                    ),
                    child: const CircleAvatar(
                      radius: 27,
                      backgroundColor: AppColors.lime,
                      child: AliIcon(AliIcons.plus,
                          size: 24, strokeWidth: 2, color: AppColors.primary),
                    ),
                  ),
                  _label('Ajouter', AppColors.textSecondary, 400),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _label(String text, Color color, int weight) =>
      MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.2,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            text,
            style: AppText.inter(11, weight: weight, color: color),
          ),
        ),
      );
}
