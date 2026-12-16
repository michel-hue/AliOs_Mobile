/// Service d'authentification simulé (mock — aucun appel réseau réel).
///
/// Stocke en mémoire un "JWT" simulé et notifie les écrans via [ValueNotifier].
import 'package:flutter/material.dart';

import '../models/user.dart';

class AuthService {
  AuthService._internal();
  static final AuthService instance = AuthService._internal();

  final ValueNotifier<User?> _user = ValueNotifier<User?>(null);
  ValueNotifier<User?> get user => _user;

  bool get isAuthenticated => _user.value != null;
  User? get currentUser => _user.value;

  static const _delay = Duration(milliseconds: 700);

  /// Comptes pré-enregistrés pour la démo (email -> mot de passe).
  static final Map<String, String> _demoAccounts = {
    'donateur@example.com': 'password',
    'beneficiaire@example.com': 'password',
  };

  static final Map<String, Map<String, dynamic>> _demoProfiles = {
    'donateur@example.com': {
      'id': 'u1',
      'name': 'Marie Donateur',
      'role': 'donor',
    },
    'beneficiaire@example.com': {
      'id': 'u2',
      'name': 'Luc Bénéficiaire',
      'role': 'beneficiary',
    },
  };

  Future<void> login(String email, String password) async {
    await Future.delayed(_delay);
    final trimmed = email.trim().toLowerCase();
    final stored = _demoAccounts[trimmed];
    if (stored == null || stored != password) {
      throw Exception('E-mail ou mot de passe incorrect.');
    }
    final profile = _demoProfiles[trimmed];
    if (profile == null) {
      throw Exception('Profil introuvable.');
    }
    _user.value = User(
      id: profile['id'] as String,
      email: trimmed,
      name: profile['name'] as String,
      role: profile['role'] == 'donor' ? UserRole.donor : UserRole.beneficiary,
      token: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.simulated.jwt.token',
      createdAt: DateTime.now(),
    );
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
    required UserRole role,
  }) async {
    await Future.delayed(_delay);
    final trimmed = email.trim().toLowerCase();
    if (_demoAccounts.containsKey(trimmed)) {
      throw Exception('Ce compte existe déjà.');
    }
    _demoAccounts[trimmed] = password;
    _demoProfiles[trimmed] = {
      'id': 'u${DateTime.now().millisecondsSinceEpoch}',
      'name': name,
      'role': role.name,
    };
    _user.value = User(
      id: (_demoProfiles[trimmed]!['id'] as String),
      email: trimmed,
      name: name,
      role: role,
      token: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.simulated.jwt.token',
      createdAt: DateTime.now(),
    );
  }

  /// Simulation d'un envoi de lien de réinitialisation.
  Future<void> resetPassword(String email) async {
    await Future.delayed(const Duration(milliseconds: 600));
    if (email.trim().isEmpty) {
      throw Exception('Veuillez saisir une adresse e-mail.');
    }
    // Toujours succès en démo.
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _user.value = null;
  }
}
