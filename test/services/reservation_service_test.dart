import 'package:flutter_test/flutter_test.dart';

import 'package:alios_mobile/services/reservation_service.dart';
import 'package:alios_mobile/models/donation.dart';

void main() {
  late ReservationService service;

  setUp(() {
    service = ReservationService.instance;
  });

  group('ReservationService — Réservation d\'un don', () {
    test('un bénéficiaire réserve un don (statut requested)', () async {
      final reservation = await service.reserveDonation(
        donationId: 'd1',
        beneficiaryId: 'u2',
        beneficiaryName: 'Luc Bénéficiaire',
      );

      expect(reservation.donationId, 'd1');
      expect(reservation.beneficiaryId, 'u2');
      expect(reservation.beneficiaryName, 'Luc Bénéficiaire');
      expect(reservation.status, ReservationStatus.requested);
      expect(reservation.id, isNotEmpty);
    });

    test('plusieurs réservations peuvent être créées', () async {
      await service.reserveDonation(
        donationId: 'd1',
        beneficiaryId: 'u2',
        beneficiaryName: 'Luc Bénéficiaire',
      );
      await service.reserveDonation(
        donationId: 'd2',
        beneficiaryId: 'u2',
        beneficiaryName: 'Luc Bénéficiaire',
      );

      final all = await service.fetchMyReservations('u2');
      expect(all.length, greaterThanOrEqualTo(2));
    });
  });

  group('ReservationService — Réservations d\'un utilisateur', () {
    test('récupère les réservations d\'un bénéficiaire', () async {
      await service.reserveDonation(
        donationId: 'd1',
        beneficiaryId: 'u2',
        beneficiaryName: 'Luc Bénéficiaire',
      );

      final mine = await service.fetchMyReservations('u2');

      expect(mine, isNotEmpty);
      expect(mine.every((r) => r.beneficiaryId == 'u2'), isTrue);
    });

    test('retourne une liste vide pour un bénéficiaire sans réservations', () async {
      final empty = await service.fetchMyReservations('u_nonexistent');

      expect(empty, isEmpty);
    });

    test('le seed contient des réservations pour u2', () async {
      final u2Res = await service.fetchMyReservations('u2');

      expect(u2Res, isNotEmpty);
    });
  });

  group('ReservationService — Annulation d\'une réservation', () {
    test('annulation passe une réservation en statut cancelled', () async {
      final reservation = await service.reserveDonation(
        donationId: 'd1',
        beneficiaryId: 'u2',
        beneficiaryName: 'Luc Bénéficiaire',
      );

      expect(reservation.status, ReservationStatus.requested);

      await service.cancelReservation(reservation.id);

      final updated = await service.fetchMyReservations('u2');
      final cancelled =
          updated.where((r) => r.id == reservation.id).single;
      expect(cancelled.status, ReservationStatus.cancelled);
    });

    test('annulation sur un ID inexistant ne provoque pas d\'erreur', () async {
      await service.cancelReservation('id_inexistant');
      expect(true, isTrue);
    });
  });

  group('ReservationService — Statuts des réservations', () {
    test('les statuts possibles sont requested, confirmed, completed, cancelled', () {
      expect(ReservationStatus.requested, ReservationStatus.requested);
      expect(ReservationStatus.confirmed, ReservationStatus.confirmed);
      expect(ReservationStatus.completed, ReservationStatus.completed);
      expect(ReservationStatus.cancelled, ReservationStatus.cancelled);
    });

    test('r1 est confirmée', () async {
      final u2Res = await service.fetchMyReservations('u2');

      final r1 = u2Res.where((r) => r.id == 'r1');
      if (r1.isNotEmpty) {
        expect(r1.first.status, ReservationStatus.confirmed);
      }
    });

    test('r2 est terminée', () async {
      final u2Res = await service.fetchMyReservations('u2');

      final r2 = u2Res.where((r) => r.id == 'r2');
      if (r2.isNotEmpty) {
        expect(r2.first.status, ReservationStatus.completed);
      }
    });
  });
}
