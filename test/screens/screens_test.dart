import 'package:alios_mobile/main.dart';
import 'package:alios_mobile/services/auth_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Les 18 écrans de la maquette et un texte propre à chacun.
const ecrans = {
  '/': 'Commencer',
  '/connexion': 'Se connecter',
  '/inscription': 'Créer mon compte',
  '/mot-de-passe-oublie': 'Envoyer le lien',
  '/compte-en-attente': 'Retour à la connexion',
  '/accueil-donateur': 'Publiés récemment',
  '/accueil-ong': 'Prochain retrait',
  '/mes-dons': 'Remise confirmée le 01/12',
  '/publier-un-don': 'Publier le don',
  '/suivi-et-remise': 'Confirmer la remise',
  '/recherche-de-dons': 'Bananes plantain',
  '/detail-don-ong': 'Réserver ce don',
  '/reservations-et-recuperation': 'Confirmer la récupération',
  '/messages': 'Espoir Partagé',
  '/conversation': 'Voir le don',
  '/notifications': 'Don attribué',
  '/signalement': 'Envoyer le signalement',
  '/profil': 'Se déconnecter',
};

Future<void> chargerPolices() async {
  for (final (famille, fichier) in [
    ('Inter', 'Inter'),
    ('Fraunces', 'Fraunces'),
  ]) {
    final loader = FontLoader(famille)
      ..addFont(rootBundle.load('assets/fonts/$fichier.ttf'));
    await loader.load();
  }
}

Future<void> ouvrir(WidgetTester t, String route, {Size? taille}) async {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = taille ?? const Size(390, 844);
  addTearDown(t.view.reset);
  await t.pumpWidget(const AliOsApp());
  if (route != '/') {
    t.state<NavigatorState>(find.byType(Navigator)).pushNamed(route);
  }
  await t.pumpAndSettle();
}

Future<void> toucher(WidgetTester t, String texte) async {
  final cible = find.text(texte).last;
  await t.ensureVisible(cible);
  await t.pumpAndSettle();
  await t.tap(cible);
  await t.pumpAndSettle(const Duration(milliseconds: 100));
}

Future<void> seConnecter(WidgetTester t, String email) async {
  await ouvrir(t, '/connexion');
  await t.enterText(find.byType(TextField).first, email);
  await t.enterText(find.byType(TextField).last, 'password');
  await t.tap(find.text('Se connecter'));
  await t.pump(const Duration(seconds: 1));
  await t.pumpAndSettle();
}

void main() {
  setUpAll(chargerPolices);
  tearDown(() => AuthService.instance.user.value = null);

  group('Chaque écran s\'affiche sans débordement', () {
    for (final MapEntry(key: route, value: texte) in ecrans.entries) {
      testWidgets('$route — 390 × 844', (t) async {
        await ouvrir(t, route);
        expect(find.text(texte), findsOneWidget);
      });

      testWidgets('$route — 320 × 568, texte agrandi, encoches', (t) async {
        t.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
        t.view.padding = const FakeViewPadding(top: 47, bottom: 34);
        t.view.viewPadding = const FakeViewPadding(top: 47, bottom: 34);
        await ouvrir(t, route, taille: const Size(320, 568));
        expect(find.text(texte), findsOneWidget);
      });
    }
  });

  group('Connexion', () {
    testWidgets('un donateur arrive sur son accueil', (t) async {
      await seConnecter(t, 'donateur@example.com');
      expect(find.text('Publiés récemment'), findsOneWidget);
    });

    testWidgets('une ONG arrive sur le sien, avec sa navigation', (t) async {
      await seConnecter(t, 'beneficiaire@example.com');
      expect(find.text('Prochain retrait'), findsOneWidget);
      await toucher(t, 'Messages');
      expect(find.text('Réservations'), findsOneWidget);
      expect(find.text('Ajouter'), findsNothing);
      await toucher(t, 'Profil');
      expect(find.text('Compte ONG · Validé'), findsOneWidget);
    });

    testWidgets('des identifiants faux affichent une erreur', (t) async {
      await seConnecter(t, 'inconnu@example.com');
      expect(find.text('Identifiant ou mot de passe incorrect.'),
          findsOneWidget);
    });
  });

  testWidgets('l\'inscription mène au compte en attente', (t) async {
    await ouvrir(t, '/inscription');
    await toucher(t, 'Créer mon compte');
    expect(find.text('Renseignez tous les champs.'), findsOneWidget);

    final champs = find.byType(TextField);
    await t.enterText(champs.at(0), 'Nouvelle ONG');
    await t.enterText(champs.at(1), 'nouvelle-ong@example.com');
    await t.enterText(champs.at(2), 'Cocody');
    await t.enterText(champs.at(3), 'motdepasse');
    await toucher(t, 'ONG');
    await toucher(
        t,
        'J\'accepte les conditions d\'utilisation et la politique '
        'de confidentialité.');
    await t.ensureVisible(find.text('Créer mon compte'));
    await t.tap(find.text('Créer mon compte'));
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(find.text('Compte en attente de validation'), findsOneWidget);
    expect(AuthService.instance.currentUser!.isBeneficiary, isTrue);
  });

  testWidgets('la barre donateur ouvre chaque onglet', (t) async {
    await ouvrir(t, '/accueil-donateur');
    await toucher(t, 'Mes dons');
    expect(find.text('Terminés'), findsOneWidget);
    await toucher(t, 'Messages');
    expect(find.text('Cœur Ouvert'), findsOneWidget);
    await toucher(t, 'Profil');
    expect(find.text('Compte donateur · Validé'), findsOneWidget);
    await toucher(t, 'Ajouter');
    expect(find.text('Publier le don'), findsOneWidget);
    await toucher(t, 'Publier le don');
    expect(find.text('Retrait demain à 10:00'), findsOneWidget);
    await toucher(t, 'Accueil');
    expect(find.text('Publiés récemment'), findsOneWidget);
  });

  testWidgets('les onglets de Mes dons filtrent la liste', (t) async {
    await ouvrir(t, '/mes-dons');
    await toucher(t, 'Terminés');
    expect(find.text('Oranges'), findsOneWidget);
    expect(find.text('Lait UHT 1 L'), findsNothing);
  });

  testWidgets('la recherche combine texte, filtres et catégories', (t) async {
    await ouvrir(t, '/recherche-de-dons');
    await toucher(t, 'Fruits');
    expect(find.text('Bananes plantain'), findsOneWidget);
    expect(find.text('Pain de mie'), findsNothing);
    await toucher(t, 'Tous');
    await toucher(t, 'Commune');
    await toucher(t, 'Marcory');
    expect(find.text('Pain de mie'), findsOneWidget);
    expect(find.text('Bananes plantain'), findsNothing);
    await t.enterText(find.byType(TextField), 'lait');
    await t.pumpAndSettle();
    expect(find.text('Aucun don ne correspond à votre recherche.'),
        findsOneWidget);
  });

  testWidgets('réserver, confirmer et signaler changent d\'état', (t) async {
    await ouvrir(t, '/detail-don-ong');
    await toucher(t, 'Réserver ce don');
    expect(find.text('Demande envoyée'), findsOneWidget);

    await ouvrir(t, '/suivi-et-remise');
    await toucher(t, 'Confirmer la remise');
    expect(find.text('Confirmée par vous'), findsOneWidget);

    await ouvrir(t, '/signalement');
    await toucher(t, 'Envoyer le signalement');
    expect(find.text('Signalement transmis à l\'administrateur.'),
        findsOneWidget);
  });

  testWidgets('une réservation annulée passe dans l\'historique', (t) async {
    await ouvrir(t, '/reservations-et-recuperation');
    await toucher(t, 'Annuler la demande');
    expect(find.text('Tomates fraîches · 40 kg'), findsNothing);
    await toucher(t, 'Historique');
    expect(find.text('Annulée aujourd\'hui'), findsOneWidget);
  });

  testWidgets('la conversation envoie réponses rapides et saisie', (t) async {
    await ouvrir(t, '/conversation');
    await toucher(t, 'Le don est prêt.');
    expect(find.text('Le don est prêt.'), findsNWidgets(2));
    await t.enterText(find.byType(TextField), 'À demain');
    await toucher(t, 'Envoyer');
    expect(find.text('À demain'), findsOneWidget);
  });
}
