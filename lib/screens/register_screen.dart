import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../models/user.dart';
import '../services/auth_service.dart';
import '../widgets/ali_buttons.dart';
import '../widgets/ali_fields.dart';
import '../widgets/ali_icon.dart';
import '../widgets/ali_surfaces.dart';

/// Écran Inscription : choix du profil (donateur / ONG) et création du compte.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  static const String routeName = '/inscription';

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nom = TextEditingController();
  final _identifiant = TextEditingController();
  final _adresse = TextEditingController();
  final _motDePasse = TextEditingController();
  UserRole _role = UserRole.donor;
  bool _accepte = false;
  bool _enCours = false;
  String? _erreur;

  @override
  void dispose() {
    _nom.dispose();
    _identifiant.dispose();
    _adresse.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  String? _valider() {
    if (_nom.text.trim().isEmpty ||
        _identifiant.text.trim().isEmpty ||
        _adresse.text.trim().isEmpty) {
      return 'Renseignez tous les champs.';
    }
    if (_motDePasse.text.length < 8) {
      return 'Le mot de passe doit contenir 8 caractères minimum.';
    }
    if (!_accepte) return 'Acceptez les conditions d\'utilisation.';
    return null;
  }

  Future<void> _creer() async {
    FocusScope.of(context).unfocus();
    final erreur = _valider();
    setState(() {
      _erreur = erreur;
      _enCours = erreur == null;
    });
    if (erreur != null) return;
    try {
      await AuthService.instance.register(
        email: _identifiant.text,
        password: _motDePasse.text,
        name: _nom.text.trim(),
        role: _role,
      );
      if (!mounted) return;
      Navigator.pushNamed(context, '/compte-en-attente');
      setState(() => _enCours = false);
    } on Exception {
      if (!mounted) return;
      setState(() {
        _enCours = false;
        _erreur = 'Ce compte existe déjà.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleIconButton(
                  AliIcons.back,
                  label: 'Retour',
                  onTap: () => goBack(context, '/connexion'),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 6,
                children: [
                  Text('Créer un compte', style: AppText.fraunces(30)),
                  Text('Rejoignez la communauté solidaire.',
                      style: AppText.muted(14)),
                ],
              ),
              Row(
                spacing: 10,
                children: [
                  _choixRole(
                      UserRole.donor, 'Donateur', 'Commerce, entreprise'),
                  _choixRole(
                      UserRole.beneficiary, 'ONG', 'Association, structure'),
                ],
              ),
              AliField(
                label: 'Nom de l\'organisation',
                hint: 'Ex. Super Marché Soleil',
                height: 50,
                controller: _nom,
                textInputAction: TextInputAction.next,
              ),
              AliField(
                label: 'Téléphone ou e-mail',
                hint: '+225 07 00 00 00 00',
                height: 50,
                controller: _identifiant,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              AliField(
                label: 'Adresse',
                hint: 'Quartier, rue, commune',
                height: 50,
                controller: _adresse,
                textInputAction: TextInputAction.next,
              ),
              AliField(
                label: 'Mot de passe',
                hint: '8 caractères minimum',
                height: 50,
                controller: _motDePasse,
                obscure: true,
                textInputAction: TextInputAction.done,
              ),
              _conditions(),
              if (_erreur != null) StatusBanner(_erreur!, isError: true),
              PillButton(
                _enCours ? 'Création…' : 'Créer mon compte',
                height: 54,
                onTap: _enCours ? null : _creer,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _choixRole(UserRole role, String titre, String detail) {
    final actif = role == _role;
    return Expanded(
      child: Semantics(
        button: true,
        selected: actif,
        child: GestureDetector(
          onTap: () => setState(() => _role = role),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: actif ? AppColors.greenSoft : AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: actif ? AppColors.primary : AppColors.divider,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titre,
                    style: AppText.inter(14, weight: 700, height: 23 / 14)),
                Text(detail, style: AppText.muted(12, height: 22.4 / 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _conditions() => Semantics(
        checked: _accepte,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => setState(() => _accepte = !_accepte),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 10,
            children: [
              SizedBox.square(
                dimension: 20,
                child: Center(
                  child: Container(
                    width: 13,
                    height: 13,
                    decoration: BoxDecoration(
                      color: _accepte ? AppColors.primary : AppColors.surface,
                      borderRadius: BorderRadius.circular(2.5),
                      border: Border.all(
                        color: _accepte
                            ? AppColors.primary
                            : AppColors.controlBorder,
                      ),
                    ),
                    child: _accepte
                        ? const Icon(Icons.check,
                            size: 11, color: AppColors.surface)
                        : null,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  'J\'accepte les conditions d\'utilisation et la politique '
                  'de confidentialité.',
                  style: AppText.inter(13, height: 1.4),
                ),
              ),
            ],
          ),
        ),
      );
}
