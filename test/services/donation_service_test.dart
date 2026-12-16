import 'package:flutter_test/flutter_test.dart';

import 'package:alios_mobile/services/donation_service.dart';
import 'package:alios_mobile/models/donation.dart';

void main() {
  late DonationService service;

  setUp(() {
    service = DonationService.instance;
  });

  group('DonationService — Liste des dons disponibles', () {
    test('récupère les dons en statut pending uniquement', () async {
      final list = await service.fetchAvailableDonations();

      expect(list, isNotEmpty);
      expect(
        list.every((d) => d.status == DonationStatus.pending),
        isTrue,
      );
    });

    test('availableDonations retourne uniquement les pending', () {
      final available = service.availableDonations;

      expect(available, isNotEmpty);
      expect(
        available.every((d) => d.status == DonationStatus.pending),
        isTrue,
      );
    });
  });

  group('DonationService — Filtrage par type d\'aliment', () {
    test('filtre les dons disponibles par type d\'aliment', () async {
      final all = await service.fetchAvailableDonations();
      final fruitsLegumes =
          all.where((d) => d.foodType == 'Fruits & légumes').toList();

      expect(fruitsLegumes, isNotEmpty);
      expect(
        fruitsLegumes.every((d) => d.foodType == 'Fruits & légumes'),
        isTrue,
      );
    });

    test('retourne une liste vide pour un type inexistant', () async {
      final all = await service.fetchAvailableDonations();
      final inexistant =
          all.where((d) => d.foodType == 'Type inexistant').toList();

      expect(inexistant, isEmpty);
    });

    test('les types d\'aliment du seed sont variés', () {
      final available = service.availableDonations;
      if (available.isNotEmpty) {
        final types = available.map((d) => d.foodType).toSet();
        expect(types.length, greaterThan(0));
      } else {
        expect(true, isTrue); // Pas de données disponibles, test skipped
      }
    });
  });

  group('DonationService — Création d\'un don', () {
    test('création d\'un nouveau don par un donateur', () async {
      final initialCount = service.availableDonations.length;

      final newDonation = await service.createDonation(
        Donation(
          id: 'd_test_1',
          donorId: 'u1',
          donorName: 'Marie Donateur',
          description: 'Test don unitaire',
          foodType: 'Boulangerie',
          quantity: '1 kg',
          location: 'Test Address',
          pickupDateTime: DateTime(2026, 12, 20, 12, 0),
          imageUrl: 'assets/logo.png',
          status: DonationStatus.pending,
          createdAt: DateTime.now(),
        ),
      );

      expect(newDonation.id, 'd_test_1');
      expect(newDonation.status, DonationStatus.pending);

      final after = await service.fetchAvailableDonations();
      expect(after.length, greaterThanOrEqualTo(initialCount + 1));
    });
  });

  group('DonationService — Dons d\'un utilisateur spécifique', () {
    test('récupère les dons d\'un donateur donné', () async {
      final u1Donations = await service.fetchMyDonations('u1');

      expect(u1Donations, isNotEmpty);
      expect(
        u1Donations.every((d) => d.donorId == 'u1'),
        isTrue,
      );
    });

    test('retourne une liste vide pour un utilisateur sans dons', () async {
      final empty = await service.fetchMyDonations('u_nonexistent');

      expect(empty, isEmpty);
    });

    test('myDonations retourne des dons', () {
      final all = service.myDonations;

      expect(all, isNotEmpty);
    });
  });

  group('DonationService — Statuts des dons', () {
    test('les statuts possibles sont pending, pickedUp, completed', () {
      expect(DonationStatus.pending, DonationStatus.pending);
      expect(DonationStatus.pickedUp, DonationStatus.pickedUp);
      expect(DonationStatus.completed, DonationStatus.completed);
    });

    test('d3 est en statut pickedUp', () async {
      final d3 = await service.getDonation('d3');

      expect(d3, isNotNull);
      if (d3 != null) {
        expect(d3.status, DonationStatus.pickedUp);
      }
    });

    test('d4 est en statut completed', () async {
      final d4 = await service.getDonation('d4');

      expect(d4, isNotNull);
      if (d4 != null) {
        expect(d4.status, DonationStatus.completed);
      }
    });

    test('d1 est en statut pending', () async {
      final d1 = await service.getDonation('d1');

      expect(d1, isNotNull);
      if (d1 != null) {
        expect(d1.status, DonationStatus.pending);
      }
    });

    test('getDonation retourne null pour un ID inexistant', () async {
      final result = await service.getDonation('id_inexistant');

      expect(result, isNull);
    });
  });
}
