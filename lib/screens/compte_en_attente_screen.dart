import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../services/auth_service.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_icon.dart';

/// Écran Compte en attente de validation par un administrateur.
class CompteEnAttenteScreen extends StatelessWidget {
  const CompteEnAttenteScreen({super.key});

  static const String routeName = '/compte-en-attente';

  void _retour(BuildContext context) {
    AuthService.instance.logout();
    Navigator.pushNamedAndRemoveUntil(context, '/connexion', (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 20,
              children: [
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.amberSoft,
                  child: AliIcon(AliIcons.clock,
                      size: 44, strokeWidth: 1.6, color: AppColors.amberText),
                ),
                Text(
                  'Compte en attente de validation',
                  textAlign: TextAlign.center,
                  style: AppText.fraunces(28, height: 1.2),
                ),
                Text(
                  'Un administrateur vérifie vos informations. Vous recevrez '
                  'une notification dès que votre compte sera validé. La '
                  'publication et la réservation seront alors disponibles.',
                  textAlign: TextAlign.center,
                  style: AppText.muted(14, height: 1.6),
                ),
                PillButton(
                  'Retour à la connexion',
                  height: 56,
                  background: Colors.transparent,
                  foreground: AppColors.primary,
                  border: const BorderSide(color: AppColors.primary),
                  onTap: () => _retour(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
