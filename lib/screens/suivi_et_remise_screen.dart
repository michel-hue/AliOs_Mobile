import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';

/// Écran Suivi et remise, côté donateur : étapes du don et demandes reçues.
class SuiviEtRemiseScreen extends StatefulWidget {
  const SuiviEtRemiseScreen({super.key});

  static const String routeName = '/suivi-et-remise';

  @override
  State<SuiviEtRemiseScreen> createState() => _SuiviEtRemiseScreenState();
}

class _SuiviEtRemiseScreenState extends State<SuiviEtRemiseScreen> {
  bool _confirmee = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SafeArea(
              bottom: false,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 14,
                  children: [
                    _entete(),
                    _etapes(),
                    Text('Demandes reçues', style: AppText.fraunces(20)),
                    _demandePrioritaire(),
                    AliCard(
                      child: _demande(
                          '2. Espoir Partagé', '10:41 · en file d\'attente'),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            top: false,
            minimum: const EdgeInsets.only(bottom: 30),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: PillButton(
                _confirmee ? 'Remise confirmée' : 'Confirmer la remise',
                height: 54,
                background:
                    _confirmee ? AppColors.greenSoft : AppColors.primary,
                foreground:
                    _confirmee ? AppColors.primaryLight : AppColors.surface,
                onTap: _confirmee
                    ? null
                    : () => setState(() => _confirmee = true),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _entete() => Row(
        spacing: 12,
        children: [
          CircleIconButton(
            AliIcons.back,
            label: 'Retour',
            onTap: () => goBack(context, '/mes-dons'),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tomates fraîches', style: AppText.fraunces(26)),
                Text('40 kg · à consommer avant le 15/12',
                    style: AppText.muted(12)),
              ],
            ),
          ),
        ],
      );

  Widget _etapes() => AliCard(
        child: Column(
          children: [
            const _Etape('Publié', '10/12 à 09:12', etat: _EtatEtape.faite),
            const _Etape('Réservé', '10/12 à 10:30', etat: _EtatEtape.faite),
            _Etape(
              'Remise confirmée',
              _confirmee ? 'Confirmée par vous' : 'Prévue demain à 10:00',
              numero: 3,
              etat: _confirmee ? _EtatEtape.faite : _EtatEtape.enCours,
            ),
            const _Etape('Terminé', 'Après confirmation de l\'ONG',
                numero: 4, etat: _EtatEtape.aVenir),
          ],
        ),
      );

  Widget _demandePrioritaire() => AliCard(
        borderColor: AppColors.primary,
        child: Row(
          spacing: 12,
          children: [
            Expanded(
                child: _demande('1. Main Tendue', '10:30 · prioritaire')),
            PillButton(
              'Message',
              height: 46,
              fontSize: 13,
              padding: const EdgeInsets.symmetric(horizontal: 17),
              background: AppColors.surface,
              foreground: AppColors.primary,
              border: const BorderSide(color: AppColors.primary),
              onTap: () => Navigator.pushNamed(context, '/conversation'),
            ),
          ],
        ),
      );

  Widget _demande(String nom, String detail) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(nom, style: AppText.inter(14, weight: 600, height: 1.4)),
          Text(detail, style: AppText.muted(12, height: 1.4)),
        ],
      );
}

enum _EtatEtape { faite, enCours, aVenir }

class _Etape extends StatelessWidget {
  const _Etape(this.titre, this.detail, {this.numero, required this.etat});

  final String titre;
  final String detail;
  final int? numero;
  final _EtatEtape etat;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 40),
        child: Row(
          spacing: 12,
          children: [
            Container(
              width: 28,
              height: 28,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: switch (etat) {
                  _EtatEtape.faite => AppColors.primary,
                  _EtatEtape.enCours => AppColors.lime,
                  _EtatEtape.aVenir => AppColors.greenSoft,
                },
              ),
              child: etat == _EtatEtape.faite
                  ? const CustomPaint(
                      size: Size.square(28), painter: _CochePainter())
                  : Text(
                      '$numero',
                      style: AppText.inter(12,
                          weight: 700, color: AppColors.primary),
                    ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titre, style: AppText.inter(14, height: 1.35)),
                  Text(detail, style: AppText.muted(12, height: 1.35)),
                ],
              ),
            ),
          ],
        ),
      );
}

/// Coche « ✓ » dessinée : le glyphe n'existe pas dans Inter.
class _CochePainter extends CustomPainter {
  const _CochePainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      Path()
        ..moveTo(10.1, 13.2)
        ..lineTo(12.6, 16.2)
        ..quadraticBezierTo(14.3, 11, 17.7, 7.8),
      Paint()
        ..color = AppColors.lime
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );
  }

  @override
  bool shouldRepaint(_CochePainter old) => false;
}
