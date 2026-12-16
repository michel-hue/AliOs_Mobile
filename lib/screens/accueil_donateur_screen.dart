import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/food_art.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Accueil donateur : statistiques, publication et dons récents.
class AccueilDonateurScreen extends StatelessWidget {
  const AccueilDonateurScreen({super.key});

  static const String routeName = '/accueil-donateur';

  @override
  Widget build(BuildContext context) {
    void open(String route) => Navigator.pushNamed(context, route);

    return TabScaffold(
      tab: AliTab.accueil,
      ong: false,
      spacing: 16,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bonjour,', style: AppText.muted(13)),
                  Text('Super Marché Soleil',
                      style: AppText.fraunces(26, height: 1.15)),
                ],
              ),
            ),
            CircleIconButton(
              AliIcons.bell,
              label: 'Notifications, nouvelles',
              color: AppColors.textPrimary,
              showBadge: true,
              onTap: () => open('/notifications'),
            ),
          ],
        ),
        const Column(
          spacing: 10,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: StatTile(
                    value: '1 284',
                    label: 'dons effectués',
                    background: AppColors.primary,
                    valueColor: AppColors.lime,
                    labelColor: AppColors.onPrimaryMuted,
                    valueHeight: 32 / 28,
                  ),
                ),
                Expanded(
                  child: StatTile(
                    value: '87',
                    label: 'ONG aidées',
                    background: AppColors.greenSoft,
                    valueHeight: 32 / 28,
                  ),
                ),
              ],
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: StatTile(
                    value: '14',
                    label: 'dons en attente',
                    background: AppColors.amberSoft,
                    labelColor: AppColors.amberText,
                    valueHeight: 32 / 28,
                  ),
                ),
                Expanded(
                  child: StatTile(
                    value: '36,4 t',
                    label: 'sauvées en 2026',
                    background: AppColors.greenSoft,
                    valueHeight: 32 / 28,
                  ),
                ),
              ],
            ),
          ],
        ),
        PillButton(
          'Publier un don',
          height: 54,
          icon: AliIcons.plus,
          background: AppColors.lime,
          foreground: AppColors.primary,
          onTap: () => open('/publier-un-don'),
        ),
        AliCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          radius: 18,
          color: AppColors.amberSoft,
          borderColor: null,
          onTap: () => open('/suivi-et-remise'),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Main Tendue a réservé vos tomates',
                      style: AppText.inter(14,
                          weight: 600,
                          height: 1.35,
                          color: AppColors.amberText),
                    ),
                    Text(
                      'Récupération demain à 10:00',
                      style: AppText.inter(12,
                          height: 1.35, color: AppColors.amberText),
                    ),
                  ],
                ),
              ),
              const AliIcon(AliIcons.chevronRight, color: AppColors.amberText),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(
              child: Text('Publiés récemment', style: AppText.fraunces(21)),
            ),
            TextLink('Tout voir', onTap: () => open('/mes-dons')),
          ],
        ),
        _DonRecent(
          art: FoodArt.tomates,
          nom: 'Tomates fraîches',
          detail: '40 kg · il y a 1 h',
          statut: const StatusChip('Réservé',
              background: AppColors.amberSoft,
              foreground: AppColors.amberText),
          onTap: () => open('/suivi-et-remise'),
        ),
        _DonRecent(
          art: FoodArt.laitBulles,
          nom: 'Lait UHT 1 L',
          detail: '200 L · il y a 3 h',
          statut: const StatusChip('Disponible',
              background: AppColors.greenSoft,
              foreground: AppColors.primaryLight),
          onTap: () => open('/suivi-et-remise'),
        ),
      ],
    );
  }
}

class _DonRecent extends StatelessWidget {
  const _DonRecent({
    required this.art,
    required this.nom,
    required this.detail,
    required this.statut,
    required this.onTap,
  });

  final FoodArt art;
  final String nom;
  final String detail;
  final Widget statut;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => AliCard(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        radius: 18,
        onTap: onTap,
        child: Row(
          spacing: 12,
          children: [
            FoodImage.thumb(art),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nom,
                      style: AppText.inter(14, weight: 600, height: 1.35)),
                  Text(detail, style: AppText.muted(12, height: 1.35)),
                ],
              ),
            ),
            statut,
          ],
        ),
      );
}
