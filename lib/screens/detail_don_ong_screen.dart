import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/food_art.dart';

/// Écran Détail d'un don, côté ONG, avec réservation.
class DetailDonONGScreen extends StatefulWidget {
  const DetailDonONGScreen({super.key});

  static const String routeName = '/detail-don-ong';

  @override
  State<DetailDonONGScreen> createState() => _DetailDonONGScreenState();
}

class _DetailDonONGScreenState extends State<DetailDonONGScreen> {
  bool _demandeEnvoyee = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [_visuel(), _contenu()],
              ),
            ),
          ),
          _actionBasse(),
        ],
      ),
    );
  }

  Widget _visuel() {
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: 240 + top,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const FoodImage(
            FoodArt.tomatesGrandFormat,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          Positioned(
            left: 20,
            top: 24 + top,
            child: CircleIconButton(
              AliIcons.back,
              label: 'Retour',
              bordered: false,
              onTap: () => goBack(context, '/accueil-ong'),
            ),
          ),
          const Positioned(
            left: 20,
            bottom: 16,
            child: StatusChip(
              'Disponible',
              background: AppColors.surface,
              foreground: AppColors.primaryLight,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _contenu() => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                Text('Tomates fraîches',
                    style: AppText.fraunces(30, height: 1.15)),
                Text(
                  'Calibre moyen, en caisses de 10 kg. Aspect irrégulier mais '
                  'parfaitement consommables.',
                  style: AppText.muted(14, height: 1.5),
                ),
              ],
            ),
            const Column(
              spacing: 10,
              children: [
                Row(
                  spacing: 10,
                  children: [
                    Expanded(child: _Info('Quantité', '40 kg')),
                    Expanded(
                      child: _Info('À consommer avant', '15/12/2026',
                          alerte: true),
                    ),
                  ],
                ),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(child: _Info('Catégorie', 'Légumes frais')),
                    Expanded(child: _Info('Créneau de retrait', '08:00 – 18:00')),
                  ],
                ),
              ],
            ),
            _donateur(),
            Center(
              child: TextLink(
                'Signaler un problème',
                color: AppColors.dangerText,
                height: 44,
                alignment: Alignment.topCenter,
                onTap: () => Navigator.pushNamed(context, '/signalement'),
              ),
            ),
          ],
        ),
      );

  Widget _donateur() => AliCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        radius: 18,
        child: Row(
          spacing: 12,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.primary,
              child: Text('SS',
                  style: AppText.inter(14,
                      weight: 600, color: AppColors.lime)),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Super Marché Soleil',
                      style: AppText.inter(14, weight: 600, height: 1.35)),
                  Text('Rue des Jardins, Cocody',
                      style: AppText.muted(12, height: 1.35)),
                ],
              ),
            ),
            CircleIconButton(
              AliIcons.chat,
              label: 'Envoyer un message au donateur',
              onTap: () => Navigator.pushNamed(context, '/conversation'),
            ),
          ],
        ),
      );

  Widget _actionBasse() => SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 23),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              PillButton(
                _demandeEnvoyee ? 'Demande envoyée' : 'Réserver ce don',
                background:
                    _demandeEnvoyee ? AppColors.primary : AppColors.lime,
                foreground:
                    _demandeEnvoyee ? AppColors.lime : AppColors.primary,
                onTap: _demandeEnvoyee
                    ? null
                    : () => setState(() => _demandeEnvoyee = true),
              ),
              Text(
                'Premier arrivé, premier servi',
                textAlign: TextAlign.center,
                style: AppText.muted(12),
              ),
            ],
          ),
        ),
      );
}

class _Info extends StatelessWidget {
  const _Info(this.titre, this.valeur, {this.alerte = false});

  final String titre;
  final String valeur;
  final bool alerte;

  @override
  Widget build(BuildContext context) => AliCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        radius: 16,
        color: alerte ? AppColors.amberSoft : AppColors.surface,
        borderColor: alerte ? AppColors.amberSoft : AppColors.divider,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              titre,
              style: AppText.inter(12,
                  color:
                      alerte ? AppColors.amberText : AppColors.textSecondary),
            ),
            Text(valeur, style: AppText.inter(15, weight: 600)),
          ],
        ),
      );
}
