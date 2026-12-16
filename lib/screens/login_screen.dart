import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../services/auth_service.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_surfaces.dart';
import '../widgets/food_art.dart';
import '../widgets/tab_scaffold.dart';

/// Écran Connexion : en-tête vert illustré et formulaire en feuille arrondie.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  static const String routeName = '/connexion';

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifiant = TextEditingController();
  final _motDePasse = TextEditingController();
  bool _enCours = false;
  String? _erreur;

  @override
  void dispose() {
    _identifiant.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  Future<void> _connecter() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _enCours = true;
      _erreur = null;
    });
    try {
      await AuthService.instance.login(_identifiant.text, _motDePasse.text);
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        isOngSession ? '/accueil-ong' : '/accueil-donateur',
        (_) => false,
      );
    } on Exception {
      if (!mounted) return;
      setState(() {
        _enCours = false;
        _erreur = 'Identifiant ou mot de passe incorrect.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Stack(
            children: [
              _entete(top),
              Padding(
                padding: EdgeInsets.only(top: 276 + top),
                child: _formulaire(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _entete(double top) => Container(
        height: 330 + top,
        padding: EdgeInsets.only(top: top),
        color: AppColors.primary,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: 28,
              top: 40,
              child: Row(
                spacing: 8,
                children: [
                  Image.asset('assets/logo_mark.png', height: 40),
                  Text(
                    'AliOs',
                    style: AppText.fraunces(26,
                        weight: 600, color: AppColors.surface),
                  ),
                ],
              ),
            ),
            Positioned(
              right: -30,
              top: 60,
              child: FoodImage(
                FoodArt.agrumes,
                width: 150,
                height: 150,
                borderRadius: BorderRadius.circular(75),
              ),
            ),
            Positioned(
              right: 90,
              top: 190,
              child: FoodImage(
                FoodArt.feuilles,
                width: 80,
                height: 80,
                borderRadius: BorderRadius.circular(40),
              ),
            ),
            Positioned(
              left: 28,
              bottom: 74,
              child: Text.rich(
                TextSpan(
                  text: 'Bienvenue\n',
                  children: [
                    TextSpan(
                      text: 'sur aliOS',
                      style: AppText.fraunces(36,
                          italic: true, height: 1.08, color: AppColors.lime),
                    ),
                  ],
                ),
                style: AppText.fraunces(36,
                    height: 1.08, color: AppColors.surface),
              ),
            ),
          ],
        ),
      );

  Widget _formulaire() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        decoration: const BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Text(
              'Rien ne se perd, tout peut aider. Connectez-vous pour continuer.',
              style: AppText.muted(14, height: 1.5),
            ),
            AliField(
              label: 'Téléphone ou adresse e-mail',
              hint: '+225 07 00 00 00 00',
              controller: _identifiant,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
            ),
            AliField(
              label: 'Mot de passe',
              hint: '••••••••',
              controller: _motDePasse,
              obscure: true,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _connecter(),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextLink(
                'Mot de passe oublié ?',
                fontSize: 14,
                height: 32,
                onTap: () =>
                    Navigator.pushNamed(context, '/mot-de-passe-oublie'),
              ),
            ),
            if (_erreur != null) StatusBanner(_erreur!, isError: true),
            PillButton(
              _enCours ? 'Connexion…' : 'Se connecter',
              onTap: _enCours ? null : _connecter,
            ),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                Text('Pas encore de compte ? ', style: AppText.muted(14)),
                TextLink(
                  'S\'inscrire',
                  fontSize: 14,
                  weight: 700,
                  onTap: () => Navigator.pushNamed(context, '/inscription'),
                ),
              ],
            ),
          ],
        ),
      );
}
