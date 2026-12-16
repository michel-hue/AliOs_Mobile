import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_fields.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Messages : liste des conversations, commune aux deux espaces.
class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  static const String routeName = '/messages';

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

typedef _Fil = ({
  String initiales,
  String nom,
  String apercu,
  String quand,
  int nonLus,
});

class _MessagesScreenState extends State<MessagesScreen> {
  static const List<_Fil> _fils = [
    (
      initiales: 'MT',
      nom: 'Main Tendue',
      apercu: 'Parfait, nous passerons demain à 10 h.',
      quand: '10:42',
      nonLus: 2,
    ),
    (
      initiales: 'EP',
      nom: 'Espoir Partagé',
      apercu: 'Pouvons-nous passer à 14 h ?',
      quand: '09:58',
      nonLus: 1,
    ),
    (
      initiales: 'CO',
      nom: 'Cœur Ouvert',
      apercu: 'Merci pour le lait, c\'est distribué.',
      quand: 'Hier',
      nonLus: 0,
    ),
    (
      initiales: 'TS',
      nom: 'Terre Solidaire',
      apercu: 'Avez-vous des légumes cette semaine ?',
      quand: 'Lun.',
      nonLus: 0,
    ),
  ];

  // Interligne CSS du fil : 1,45 × 13 px, quelle que soit la taille du texte.
  static const _ligne = 18.85;

  String _recherche = '';

  bool _visible(_Fil f) => '${f.nom} ${f.apercu}'
      .toLowerCase()
      .contains(_recherche.trim().toLowerCase());

  @override
  Widget build(BuildContext context) {
    final fils = _fils.where(_visible).toList();
    return TabScaffold(
      tab: AliTab.messages,
      ong: isOngSession,
      spacing: 0,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      children: [
        Text('Messages', style: AppText.fraunces(28)),
        const SizedBox(height: 16),
        AliField.pill(
          semanticLabel: 'Rechercher une conversation',
          hint: 'Rechercher une conversation…',
          onChanged: (v) => setState(() => _recherche = v),
        ),
        const SizedBox(height: 8),
        for (final fil in fils) _ligneFil(fil),
        if (fils.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Text('Aucune conversation trouvée.',
                textAlign: TextAlign.center, style: AppText.muted(14)),
          ),
      ],
    );
  }

  Widget _ligneFil(_Fil fil) => InkWell(
        onTap: () => Navigator.pushNamed(context, '/conversation'),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.divider)),
          ),
          child: Row(
            spacing: 12,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.greenSoft,
                child: Text(fil.initiales,
                    style: AppText.inter(13, weight: 600)),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fil.nom,
                        style: AppText.inter(13,
                            weight: 700, height: _ligne / 13)),
                    Text(
                      fil.apercu,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppText.muted(12, height: _ligne / 12),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(fil.quand,
                      style: AppText.muted(12, height: _ligne / 12)),
                  if (fil.nonLus > 0)
                    Container(
                      constraints: const BoxConstraints(minWidth: 20),
                      decoration: const ShapeDecoration(
                        color: AppColors.lime,
                        shape: StadiumBorder(),
                      ),
                      child: Text(
                        '${fil.nonLus}',
                        textAlign: TextAlign.center,
                        style: AppText.inter(13,
                            weight: 700,
                            height: _ligne / 13,
                            color: AppColors.primary),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      );
}
