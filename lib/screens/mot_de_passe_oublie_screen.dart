import 'package:flutter/material.dart';

import '../constants/app_text.dart';
import '../services/auth_service.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';

/// Écran Mot de passe oublié : demande d'un lien de réinitialisation.
class MotDePasseOublieScreen extends StatefulWidget {
  const MotDePasseOublieScreen({super.key});

  static const String routeName = '/mot-de-passe-oublie';

  @override
  State<MotDePasseOublieScreen> createState() => _MotDePasseOublieScreenState();
}

class _MotDePasseOublieScreenState extends State<MotDePasseOublieScreen> {
  final _identifiant = TextEditingController();
  bool _enCours = false;
  bool _envoye = false;
  String? _erreur;

  @override
  void dispose() {
    _identifiant.dispose();
    super.dispose();
  }

  Future<void> _envoyer() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _enCours = true;
      _envoye = false;
      _erreur = null;
    });
    String? erreur;
    try {
      await AuthService.instance.resetPassword(_identifiant.text);
    } on Exception {
      erreur = 'Saisissez votre téléphone ou votre e-mail.';
    }
    if (!mounted) return;
    setState(() {
      _enCours = false;
      _envoye = erreur == null;
      _erreur = erreur;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 18,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleIconButton(
                  AliIcons.back,
                  label: 'Retour',
                  onTap: () => goBack(context, '/connexion'),
                ),
              ),
              Text('Mot de passe oublié',
                  style: AppText.fraunces(30, height: 1.15)),
              Text(
                'Saisissez votre téléphone ou votre e-mail. Nous vous '
                'enverrons un lien de réinitialisation.',
                style: AppText.muted(14, height: 1.5),
              ),
              AliField(
                label: 'Téléphone ou e-mail',
                hint: '+225 07 00 00 00 00',
                controller: _identifiant,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _envoyer(),
              ),
              PillButton(
                'Envoyer le lien',
                onTap: _enCours ? null : _envoyer,
              ),
              if (_envoye)
                const StatusBanner('Lien envoyé. Vérifiez vos messages.'),
              if (_erreur != null) StatusBanner(_erreur!, isError: true),
            ],
          ),
        ),
      ),
    );
  }
}
