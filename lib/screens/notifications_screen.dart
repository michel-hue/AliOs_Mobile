import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Notifications : les nouvelles sont sur fond vert pâle.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const String routeName = '/notifications';

  static const _notifications = [
    (
      titre: 'Nouvelle demande de récupération',
      texte: 'Main Tendue a demandé « Tomates fraîches » (40 kg).',
      quand: 'Il y a 12 min',
      nouvelle: true,
      route: '/suivi-et-remise',
    ),
    (
      titre: 'Don attribué',
      texte: 'Main Tendue est prioritaire : première demande valide.',
      quand: 'Il y a 12 min',
      nouvelle: true,
      route: '/suivi-et-remise',
    ),
    (
      titre: 'Message de Main Tendue',
      texte: '« Nous passerons demain à 10 h. »',
      quand: 'Il y a 8 min',
      nouvelle: true,
      route: '/conversation',
    ),
    (
      titre: 'Annonce bientôt expirée',
      texte: '« Lait UHT 1 L » expire dans 2 jours.',
      quand: 'Il y a 3 h',
      nouvelle: false,
      route: '/mes-dons',
    ),
    (
      titre: 'Récupération confirmée',
      texte: 'Table Ouverte a reçu « Oranges » (60 kg).',
      quand: 'Hier, 17:20',
      nouvelle: false,
      route: '/mes-dons',
    ),
    (
      titre: 'Demande annulée',
      texte: '« Salade verte » est de nouveau disponible.',
      quand: 'Hier, 11:05',
      nouvelle: false,
      route: '/mes-dons',
    ),
  ];

  /// Les pages de suivi sont réservées au donateur ; l'ONG suit ses dons
  /// depuis ses réservations.
  void _ouvrir(BuildContext context, String route) => Navigator.pushNamed(
        context,
        isOngSession && route != '/conversation'
            ? '/reservations-et-recuperation'
            : route,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              Row(
                spacing: 12,
                children: [
                  CircleIconButton(
                    AliIcons.back,
                    label: 'Retour',
                    color: AppColors.textPrimary,
                    onTap: () => goBack(
                      context,
                      isOngSession ? '/accueil-ong' : '/accueil-donateur',
                    ),
                  ),
                  Expanded(
                    child: Text('Notifications', style: AppText.fraunces(28)),
                  ),
                ],
              ),
              for (final n in _notifications)
                AliCard(
                  radius: 18,
                  color: n.nouvelle ? AppColors.greenPale : AppColors.surface,
                  borderColor: n.nouvelle
                      ? AppColors.greenPaleBorder
                      : AppColors.divider,
                  onTap: () => _ouvrir(context, n.route),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(n.titre,
                          style: AppText.inter(14, weight: 700, height: 1.5)),
                      Text(n.texte, style: AppText.inter(13, height: 1.45)),
                      Text(n.quand, style: AppText.muted(12, height: 1.45)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
