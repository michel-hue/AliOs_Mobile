import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Mes réservations, côté ONG : demandes en cours et historique.
class ReservationsEtRecuperationScreen extends StatefulWidget {
  const ReservationsEtRecuperationScreen({super.key});

  static const String routeName = '/reservations-et-recuperation';

  @override
  State<ReservationsEtRecuperationScreen> createState() =>
      _ReservationsEtRecuperationScreenState();
}

class _ReservationsEtRecuperationScreenState
    extends State<ReservationsEtRecuperationScreen> {
  int _onglet = 0;
  bool _confirmee = false;
  bool _annulee = false;

  @override
  Widget build(BuildContext context) {
    return TabScaffold(
      tab: AliTab.centre,
      ong: true,
      children: [
        Text('Mes réservations', style: AppText.fraunces(28)),
        SegmentedTabs(
          tabs: const ['En cours', 'Historique'],
          selected: _onglet,
          onSelect: (i) => setState(() => _onglet = i),
        ),
        if (_onglet == 0) ...[
          if (!_annulee) _prioritaire(),
          const _Carte('Riz brisé · 300 kg',
              ['Grands Moulins du Sud', '2e dans la file d\'attente']),
        ] else ...[
          if (_annulee)
            const _Carte('Tomates fraîches · 40 kg', ['Annulée aujourd\'hui']),
          const _Carte('Oranges · 60 kg',
              ['Super Marché Soleil · récupéré le 01/12']),
          const _Carte('Carottes · 70 kg',
              ['Fraîcheur Express · récupéré le 25/11']),
          const _Carte('Salade verte · 30 kg', ['Annulée le 22/11']),
        ],
      ],
    );
  }

  Widget _prioritaire() => _Carte(
        'Tomates fraîches · 40 kg',
        const [
          'Super Marché Soleil · demain à 10:00',
          'Vous êtes prioritaire (demande de 10:30)',
        ],
        actions: [
          const SizedBox(height: 12),
          PillButton(
            _confirmee ? 'Récupération confirmée' : 'Confirmer la récupération',
            height: 48,
            fontSize: 14,
            background: _confirmee ? AppColors.greenSoft : AppColors.primary,
            foreground:
                _confirmee ? AppColors.primaryLight : AppColors.surface,
            onTap: _confirmee ? null : () => setState(() => _confirmee = true),
          ),
          const SizedBox(height: 4),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              TextLink(
                'Contacter',
                height: 44,
                onTap: () => Navigator.pushNamed(context, '/conversation'),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: TextLink(
                  'Annuler la demande',
                  height: 44,
                  color: AppColors.dangerText,
                  onTap: () => setState(() => _annulee = true),
                ),
              ),
            ],
          ),
        ],
      );
}

class _Carte extends StatelessWidget {
  const _Carte(this.titre, this.details, {this.actions = const []});

  final String titre;
  final List<String> details;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) => AliCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(titre, style: AppText.inter(14, weight: 700, height: 1.4)),
            for (final d in details)
              Text(d, style: AppText.muted(12, height: 1.4)),
            ...actions,
          ],
        ),
      );
}
