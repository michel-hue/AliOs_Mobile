import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_strings.dart';

/// Modèle de don.
class Donation {
  final String id;
  final String donorId;
  final String donorName;
  final String description;
  final String foodType;
  final String quantity;
  final String location;
  final DateTime pickupDateTime;
  final String imageUrl; // URL simulée / asset
  final DonationStatus status;
  final DateTime createdAt;

  const Donation({
    required this.id,
    required this.donorId,
    required this.donorName,
    required this.description,
    required this.foodType,
    required this.quantity,
    required this.location,
    required this.pickupDateTime,
    required this.imageUrl,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'donorId': donorId,
        'donorName': donorName,
        'description': description,
        'foodType': foodType,
        'quantity': quantity,
        'location': location,
        'pickupDateTime': pickupDateTime.toIso8601String(),
        'imageUrl': imageUrl,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Donation.fromJson(Map<String, dynamic> json) => Donation(
        id: json['id'] as String,
        donorId: json['donorId'] as String,
        donorName: json['donorName'] as String,
        description: json['description'] as String,
        foodType: json['foodType'] as String,
        quantity: json['quantity'] as String,
        location: json['location'] as String,
        pickupDateTime: DateTime.parse(json['pickupDateTime'] as String),
        imageUrl: json['imageUrl'] as String? ?? '',
        status: DonationStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => DonationStatus.pending,
        ),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

enum DonationStatus { pending, pickedUp, completed }

extension DonationStatusLabel on DonationStatus {
  String label() {
    switch (this) {
      case DonationStatus.pending:
        return AppStrings.statusPendingLabel;
      case DonationStatus.pickedUp:
        return AppStrings.statusPickedUpLabel;
      case DonationStatus.completed:
        return AppStrings.statusCompletedLabel;
    }
  }

  Color color() {
    switch (this) {
      case DonationStatus.pending:
        return AppColors.statusPending;
      case DonationStatus.pickedUp:
        return AppColors.statusPickedUp;
      case DonationStatus.completed:
        return AppColors.statusCompleted;
    }
  }
}

/// Modèle de réservation.
class Reservation {
  final String id;
  final String donationId;
  final String beneficiaryId;
  final String beneficiaryName;
  final ReservationStatus status;
  final DateTime createdAt;

  const Reservation({
    required this.id,
    required this.donationId,
    required this.beneficiaryId,
    required this.beneficiaryName,
    required this.status,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'donationId': donationId,
        'beneficiaryId': beneficiaryId,
        'beneficiaryName': beneficiaryName,
        'status': status.name,
        'createdAt': createdAt.toIso8601String(),
      };

  factory Reservation.fromJson(Map<String, dynamic> json) => Reservation(
        id: json['id'] as String,
        donationId: json['donationId'] as String,
        beneficiaryId: json['beneficiaryId'] as String,
        beneficiaryName: json['beneficiaryName'] as String,
        status: ReservationStatus.values.firstWhere(
          (e) => e.name == json['status'],
          orElse: () => ReservationStatus.requested,
        ),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

enum ReservationStatus { requested, confirmed, completed, cancelled }

extension ReservationStatusLabel on ReservationStatus {
  String label() {
    switch (this) {
      case ReservationStatus.requested:
        return AppStrings.statusRequestedLabel;
      case ReservationStatus.confirmed:
        return AppStrings.statusConfirmedLabel;
      case ReservationStatus.completed:
        return AppStrings.statusCompletedLabel;
      case ReservationStatus.cancelled:
        return AppStrings.statusCancelledLabel;
    }
  }

  Color color() {
    switch (this) {
      case ReservationStatus.requested:
        return AppColors.statusRequested;
      case ReservationStatus.confirmed:
        return AppColors.statusConfirmed;
      case ReservationStatus.completed:
        return AppColors.statusCompleted;
      case ReservationStatus.cancelled:
        return AppColors.statusCancelled;
    }
  }
}
