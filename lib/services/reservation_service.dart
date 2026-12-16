/// Service de réservations simulé (mock).
import 'package:flutter/material.dart';

import '../models/donation.dart';

class ReservationService {
  ReservationService._internal() {
    _reservations.value = List.unmodifiable(_seed);
  }
  static final ReservationService instance = ReservationService._internal();

  final ValueNotifier<List<Reservation>> _reservations =
      ValueNotifier<List<Reservation>>([]);
  ValueNotifier<List<Reservation>> get reservations => _reservations;

  static const _delay = Duration(milliseconds: 600);

  final List<Reservation> _seed = [
    Reservation(
      id: 'r1',
      donationId: 'd2',
      beneficiaryId: 'u2',
      beneficiaryName: 'Luc Bénéficiaire',
      status: ReservationStatus.confirmed,
      createdAt: DateTime(2026, 12, 8, 17, 0),
    ),
    Reservation(
      id: 'r2',
      donationId: 'd4',
      beneficiaryId: 'u2',
      beneficiaryName: 'Luc Bénéficiaire',
      status: ReservationStatus.completed,
      createdAt: DateTime(2026, 12, 6, 11, 0),
    ),
  ];

  

  Future<List<Reservation>> fetchMyReservations(String beneficiaryId) async {
    await Future.delayed(_delay);
    return _reservations.value
        .where((r) => r.beneficiaryId == beneficiaryId)
        .toList();
  }

  Future<Reservation> reserveDonation({
    required String donationId,
    required String beneficiaryId,
    required String beneficiaryName,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final reservation = Reservation(
      id: 'r${DateTime.now().millisecondsSinceEpoch}',
      donationId: donationId,
      beneficiaryId: beneficiaryId,
      beneficiaryName: beneficiaryName,
      status: ReservationStatus.requested,
      createdAt: DateTime.now(),
    );
    _reservations.value = [..._reservations.value, reservation];
    return reservation;
  }

  Future<void> cancelReservation(String id) async {
    await Future.delayed(_delay);
    _reservations.value = _reservations.value
        .map((r) => r.id == id ? r.copyWith(status: ReservationStatus.cancelled) : r)
        .toList();
  }
}

extension _ReservationCopy on Reservation {
  Reservation copyWith({ReservationStatus? status}) => Reservation(
        id: id,
        donationId: donationId,
        beneficiaryId: beneficiaryId,
        beneficiaryName: beneficiaryName,
        status: status ?? this.status,
        createdAt: createdAt,
      );
}
