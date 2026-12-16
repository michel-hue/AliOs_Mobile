import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';

/// Écran Signalement : motif et description d'un problème sur un don.
class SignalementScreen extends StatefulWidget {
  const SignalementScreen({super.key});

  static const String routeName = '/signalement';

  @override
  State<SignalementScreen> createState() => _SignalementScreenState();
}

class _SignalementScreenState extends State<SignalementScreen> {
  static const _motifs = [
    'Produit impropre à la consommation',
    'Annonce inexacte',
    'Rendez-vous non honoré',
    'Autre',
  ];

  int _motif = 0;
  bool _envoye = false;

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
                children: [
                  Expanded(
                      child: Text('Signaler', style: AppText.fraunces(28))),
                  CircleIconButton(
                    AliIcons.close,
                    label: 'Fermer',
                    onTap: () => goBack(context, '/detail-don-ong'),
                  ),
                ],
              ),
              Text('Tomates fraîches · Super Marché Soleil',
                  style: AppText.muted(14)),
              for (var i = 0; i < _motifs.length; i++) _choix(i),
              const AliField(
                label: 'Description',
                hint: 'Décrivez le problème…',
                height: 120,
                fontSize: 13,
                multiline: true,
              ),
              PillButton(
                'Envoyer le signalement',
                background: AppColors.error,
                onTap: _envoye ? null : () => setState(() => _envoye = true),
              ),
              if (_envoye)
                const StatusBanner('Signalement transmis à l\'administrateur.'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _choix(int i) {
    final actif = i == _motif;
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: actif,
      child: AliCard(
        radius: 16,
        padding: const EdgeInsets.only(left: 21, right: 16),
        onTap: () => setState(() => _motif = i),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 52),
          child: Row(
            spacing: 15,
            children: [
              Container(
                width: 20,
                height: 20,
                margin: const EdgeInsets.only(top: 3),
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: actif ? AppColors.primary : AppColors.controlBorder,
                  ),
                ),
                child: actif
                    ? const DecoratedBox(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                        ),
                      )
                    : null,
              ),
              Expanded(child: Text(_motifs[i], style: AppText.inter(14))),
            ],
          ),
        ),
      ),
    );
  }
}
