import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/food_art.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Accueil ONG : prochain retrait et dons disponibles à proximité.
class AccueilONGScreen extends StatelessWidget {
  const AccueilONGScreen({super.key});

  static const String routeName = '/accueil-ong';

  static const _dons = [
    (FoodArt.bananes, 'Bananes plantain', '85 kg · Fraîcheur Express · Yopougon'),
    (FoodArt.lait, 'Lait UHT 1 L', '200 L · Super Marché Soleil · Cocody'),
    (FoodArt.pain, 'Pain de mie', '120 pièces · Boulangerie Kouadio · Marcory'),
  ];

  @override
  Widget build(BuildContext context) {
    void open(String route) => Navigator.pushNamed(context, route);

    return TabScaffold(
      tab: AliTab.accueil,
      ong: true,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Compte ONG', style: AppText.muted(13)),
            Text('Main Tendue', style: AppText.fraunces(28)),
          ],
        ),
        const Row(
          spacing: 10,
          children: [
            Expanded(
              child: StatTile(
                value: '2',
                label: 'réservations en cours',
                background: AppColors.primary,
                valueColor: AppColors.lime,
                labelColor: AppColors.onPrimaryMuted,
              ),
            ),
            Expanded(
              child: StatTile(
                value: '1 240',
                label: 'bénéficiaires servis',
                background: AppColors.amberSoft,
                labelColor: AppColors.amberText,
              ),
            ),
          ],
        ),
        AliCard(
          radius: 18,
          color: AppColors.greenSoft,
          borderColor: null,
          onTap: () => open('/reservations-et-recuperation'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Prochain retrait', style: AppText.muted(12, height: 1.4)),
              Text('Tomates fraîches · demain à 10:00',
                  style: AppText.inter(14, weight: 600, height: 1.4)),
              Text('Rue des Jardins, Cocody',
                  style: AppText.muted(12, height: 1.4)),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text('Dons disponibles', style: AppText.fraunces(21)),
            ),
            TextLink(
              'Tout voir',
              color: AppColors.textPrimary,
              onTap: () => open('/recherche-de-dons'),
            ),
          ],
        ),
        for (final (art, nom, detail) in _dons)
          AliCard(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            radius: 18,
            onTap: () => open('/detail-don-ong'),
            child: Row(
              spacing: 12,
              children: [
                FoodImage.thumb(art, size: 56),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(nom,
                          style: AppText.inter(14, weight: 700, height: 1.35)),
                      Text(detail, style: AppText.muted(12, height: 1.35)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
