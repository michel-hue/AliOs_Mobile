import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../services/auth_service.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Profil, commun aux deux espaces (donateur et ONG).
class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  static const String routeName = '/profil';

  void _deconnecter(BuildContext context) {
    AuthService.instance.logout();
    Navigator.pushNamedAndRemoveUntil(context, '/connexion', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final ong = isOngSession;
    return TabScaffold(
      tab: AliTab.profil,
      ong: ong,
      children: [
        Text('Profil', style: AppText.fraunces(28)),
        _identite(ong),
        _Groupe([
          _info('E-mail',
              ong ? 'contact@maintendue.example' : 'direction@soleil.example'),
          _info('Téléphone', '+225 07 00 00 00 00'),
          _info('Adresse', ong ? 'Cocody' : 'Rue des Jardins, Cocody'),
        ]),
        _Groupe([
          _lien(
            context,
            ong ? 'Historique des réservations' : 'Historique des dons',
            ong ? '/reservations-et-recuperation' : '/mes-dons',
          ),
          _lien(context, 'Notifications', '/notifications'),
          _lien(context, 'Changer le mot de passe', '/mot-de-passe-oublie'),
        ]),
        PillButton(
          'Se déconnecter',
          height: 50,
          background: AppColors.dangerSoft,
          foreground: AppColors.dangerText,
          onTap: () => _deconnecter(context),
        ),
      ],
    );
  }

  Widget _identite(bool ong) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          spacing: 8,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: AppColors.lime,
              child: Text(
                ong ? 'MT' : 'SS',
                style: AppText.inter(24, weight: 700, color: AppColors.primary),
              ),
            ),
            Text(
              ong ? 'Main Tendue' : 'Super Marché Soleil',
              textAlign: TextAlign.center,
              style: AppText.fraunces(22, color: AppColors.surface),
            ),
            Text(
              ong ? 'Compte ONG · Validé' : 'Compte donateur · Validé',
              style: AppText.inter(12, color: AppColors.lime),
            ),
          ],
        ),
      );

  Widget _info(String titre, String valeur) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(titre, style: AppText.muted(12, height: 1.35)),
            Text(valeur, style: AppText.inter(14, height: 1.35)),
          ],
        ),
      );

  Widget _lien(BuildContext context, String titre, String route) => InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(titre, style: AppText.inter(14, height: 1.35)),
              ),
              Text('›', style: AppText.inter(14, height: 1.35)),
            ],
          ),
        ),
      );
}

/// Carte regroupant des lignes de 56 px séparées par un filet.
class _Groupe extends StatelessWidget {
  const _Groupe(this.lignes);

  final List<Widget> lignes;

  @override
  Widget build(BuildContext context) => AliCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (i, ligne) in lignes.indexed) ...[
              if (i > 0) const ColoredBox(
                color: AppColors.divider,
                child: SizedBox(height: 1),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: ligne,
              ),
            ],
          ],
        ),
      );
}
