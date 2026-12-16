/// Service de dons simulé (mock — données en dur, délai réseau simulé).
import 'package:flutter/material.dart';

import '../models/donation.dart';

class DonationService {
  DonationService._internal() {
    _donations.value = List.unmodifiable(_seed);
  }
  static final DonationService instance = DonationService._internal();

  final ValueNotifier<List<Donation>> _donations = ValueNotifier<List<Donation>>([]);
  ValueNotifier<List<Donation>> get donations => _donations;

  static const _delay = Duration(milliseconds: 600);

  final List<Donation> _seed = [
    Donation(
      id: 'd1',
      donorId: 'u1',
      donorName: 'Marie Donateur',
      description: 'Panier de fruits et légumes de saison, produits frais.',
      foodType: 'Fruits & légumes',
      quantity: '5 kg',
      location: '12 Rue de la Paix, Paris',
      pickupDateTime: DateTime(2026, 12, 12, 10, 0),
      imageUrl: 'assets/logo.png',
      status: DonationStatus.pending,
      createdAt: DateTime(2026, 12, 9, 9, 0),
    ),
    Donation(
      id: 'd2',
      donorId: 'u1',
      donorName: 'Marie Donateur',
      description: 'Boîtes de conserve et pâtes, date limite éloignée.',
      foodType: 'Épicerie sèche',
      quantity: '10 boîtes',
      location: '45 Avenue de la République, Lyon',
      pickupDateTime: DateTime(2026, 12, 11, 14, 30),
      imageUrl: 'assets/logo.png',
      status: DonationStatus.pending,
      createdAt: DateTime(2026, 12, 8, 16, 0),
    ),
    Donation(
      id: 'd3',
      donorId: 'u1',
      donorName: 'Marie Donateur',
      description: 'Pain et viennoiseries invendus de la boulangerie.',
      foodType: 'Boulangerie',
      quantity: '3 kg',
      location: '8 Place du Marché, Marseille',
      pickupDateTime: DateTime(2026, 12, 10, 8, 0),
      imageUrl: 'assets/logo.png',
      status: DonationStatus.pickedUp,
      createdAt: DateTime(2026, 12, 7, 12, 0),
    ),
    Donation(
      id: 'd4',
      donorId: 'u1',
      donorName: 'Marie Donateur',
      description: 'Produits laitiers frais (yaourts, fromage blanc).',
      foodType: 'Produits laitiers',
      quantity: '2 kg',
      location: '22 Rue Saint-Antoine, Paris',
      pickupDateTime: DateTime(2026, 12, 9, 11, 0),
      imageUrl: 'assets/logo.png',
      status: DonationStatus.completed,
      createdAt: DateTime(2026, 12, 6, 10, 0),
    ),
  ];

  

  List<Donation> get availableDonations =>
      _donations.value.where((d) => d.status == DonationStatus.pending).toList();

  List<Donation> get myDonations => List.unmodifiable(_donations.value);

  Future<List<Donation>> fetchAvailableDonations() async {
    await Future.delayed(_delay);
    return List.unmodifiable(availableDonations);
  }

  Future<List<Donation>> fetchMyDonations(String donorId) async {
    await Future.delayed(_delay);
    return _donations.value.where((d) => d.donorId == donorId).toList();
  }

  Future<Donation> createDonation(Donation donation) async {
    await Future.delayed(const Duration(milliseconds: 900));
    _donations.value = [
      ..._donations.value,
      donation,
    ];
    return donation;
  }

  Future<Donation?> getDonation(String id) async {
    await Future.delayed(_delay);
    try {
      return _donations.value.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }
}
