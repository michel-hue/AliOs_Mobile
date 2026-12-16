import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/food_art.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Mes dons : suivi des dons publiés, filtrés par état.
class MesDonsScreen extends StatefulWidget {
  const MesDonsScreen({super.key});

  static const String routeName = '/mes-dons';

  @override
  State<MesDonsScreen> createState() => _MesDonsScreenState();
}

enum _Groupe { publies, reserves, termines }

typedef _Don = ({
  String nom,
  String detail,
  String statut,
  _Groupe groupe,
  double avancement,
  String note,
  Color fond,
  Color texte,
  FoodArt art,
});

class _MesDonsScreenState extends State<MesDonsScreen> {
  static const _onglets = ['Tous', 'Publiés', 'Réservés', 'Terminés'];

  static const List<_Don> _dons = [
    (
      nom: 'Tomates fraîches',
      detail: '40 kg · Main Tendue',
      statut: 'Réservé',
      groupe: _Groupe.reserves,
      avancement: .50,
      note: 'Retrait demain à 10:00',
      fond: AppColors.amberSoft,
      texte: AppColors.amberText,
      art: FoodArt.tomatesUni,
    ),
    (
      nom: 'Lait UHT 1 L',
      detail: '200 L',
      statut: 'Disponible',
      groupe: _Groupe.publies,
      avancement: .25,
      note: 'En attente d’une demande',
      fond: AppColors.greenSoft,
      texte: AppColors.primaryLight,
      art: FoodArt.lait,
    ),
    (
      nom: 'Pain de mie',
      detail: '120 pièces · Espoir Partagé',
      statut: 'À confirmer',
      groupe: _Groupe.reserves,
      avancement: .75,
      note: 'Confirmez la remise',
      fond: AppColors.blueSoft,
      texte: AppColors.blueText,
      art: FoodArt.pain,
    ),
    (
      nom: 'Oranges',
      detail: '60 kg · Table Ouverte',
      statut: 'Terminé',
      groupe: _Groupe.termines,
      avancement: 1,
      note: 'Remise confirmée le 01/12',
      fond: AppColors.primary,
      texte: AppColors.lime,
      art: FoodArt.oranges,
    ),
  ];

  int _onglet = 0;

  @override
  Widget build(BuildContext context) {
    return TabScaffold(
      tab: AliTab.dons,
      ong: false,
      children: [
        Text('Mes dons', style: AppText.fraunces(28)),
        SegmentedTabs(
          tabs: _onglets,
          selected: _onglet,
          onSelect: (i) => setState(() => _onglet = i),
        ),
        for (final don in _dons)
          if (_onglet == 0 || don.groupe.index == _onglet - 1) _carte(don),
      ],
    );
  }

  Widget _carte(_Don don) => AliCard(
        padding: const EdgeInsets.all(14),
        onTap: () => Navigator.pushNamed(context, '/suivi-et-remise'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 12,
              children: [
                FoodImage.thumb(don.art),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(don.nom,
                          style: AppText.inter(14, weight: 600, height: 1.35)),
                      Text(don.detail, style: AppText.muted(12, height: 1.35)),
                    ],
                  ),
                ),
                StatusChip(don.statut,
                    background: don.fond, foreground: don.texte),
              ],
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: Container(
                height: 6,
                color: AppColors.divider,
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: don.avancement,
                  heightFactor: 1,
                  child: const ColoredBox(color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(don.note, style: AppText.muted(12)),
          ],
        ),
      );
}
