import 'package:flutter_test/flutter_test.dart';

import 'package:alios_mobile/services/auth_service.dart';
import 'package:alios_mobile/models/user.dart';

void main() {
  late AuthService auth;

  setUp(() async {
    auth = AuthService.instance;
    await auth.logout();
  });

  group('AuthService — Login', () {
    test('succès avec compte démo valide (donateur)', () async {
      await auth.login('donateur@example.com', 'password');

      expect(auth.isAuthenticated, isTrue);
      expect(auth.currentUser, isNotNull);
      expect(auth.currentUser!.email, 'donateur@example.com');
      expect(auth.currentUser!.role, UserRole.donor);
      expect(auth.currentUser!.name, 'Marie Donateur');
    });

    test('succès avec compte démo valide (bénéficiaire)', () async {
      await auth.login('beneficiaire@example.com', 'password');

      expect(auth.isAuthenticated, isTrue);
      expect(auth.currentUser!.role, UserRole.beneficiary);
      expect(auth.currentUser!.name, 'Luc Bénéficiaire');
    });

    test('échec avec mauvais mot de passe', () async {
      expect(
        () async => await auth.login('donateur@example.com', 'wrongpassword'),
        throwsA(isA<Exception>()),
      );
      expect(auth.isAuthenticated, isFalse);
    });

    test('échec avec email inconnu', () async {
      expect(
        () async => await auth.login('inconnu@example.com', 'password'),
        throwsA(isA<Exception>()),
      );
      expect(auth.isAuthenticated, isFalse);
    });

    test('échec avec email vide', () async {
      expect(
        () async => await auth.login('', 'password'),
        throwsA(isA<Exception>()),
      );
    });

    test('échec avec mot de passe vide', () async {
      expect(
        () async => await auth.login('donateur@example.com', ''),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('AuthService — Inscription', () {
    test('nouvel utilisateur est inscrit et connecté', () async {
      await auth.register(
        email: 'nouveau@example.com',
        password: 'securePass123',
        name: 'Nouvel Utilisateur',
        role: UserRole.donor,
      );

      expect(auth.isAuthenticated, isTrue);
      expect(auth.currentUser!.email, 'nouveau@example.com');
      expect(auth.currentUser!.name, 'Nouvel Utilisateur');
      expect(auth.currentUser!.role, UserRole.donor);
    });

    test('échec si le compte existe déjà', () async {
      expect(
        () async => await auth.register(
          email: 'donateur@example.com',
          password: 'password',
          name: 'Marie',
          role: UserRole.donor,
        ),
        throwsA(isA<Exception>()),
      );
    });

    test('inscription d\'un bénéficiaire', () async {
      await auth.register(
        email: 'benef2@example.com',
        password: 'password',
        name: 'Benef 2',
        role: UserRole.beneficiary,
      );

      expect(auth.currentUser!.role, UserRole.beneficiary);
    });
  });

  group('AuthService — Session', () {
    test('session mémorisée après login', () async {
      await auth.login('donateur@example.com', 'password');

      expect(auth.isAuthenticated, isTrue);
      expect(auth.currentUser, isNotNull);
      expect(auth.currentUser!.token, isNotEmpty);
    });

    test('logout supprime la session', () async {
      await auth.login('donateur@example.com', 'password');
      expect(auth.isAuthenticated, isTrue);

      await auth.logout();
      expect(auth.isAuthenticated, isFalse);
      expect(auth.currentUser, isNull);
    });

    test('isAuthenticated est false par défaut', () {
      expect(auth.isAuthenticated, isFalse);
      expect(auth.currentUser, isNull);
    });
  });

  group('AuthService — Mot de passe oublié', () {
    test('retourne succès pour un email valide (simulé)', () async {
      await auth.resetPassword('donateur@example.com');
      // Pas d'exception levée = succès simulé.
      expect(true, isTrue);
    });

    test('lève une exception si email vide', () async {
      expect(
        () async => await auth.resetPassword(''),
        throwsA(isA<Exception>()),
      );
    });
  });
}
