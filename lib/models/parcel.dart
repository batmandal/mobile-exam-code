import 'parcel_status.dart';

class Parcel {
  const Parcel({
    required this.trackCode,
    required this.ownerId,
    required this.description,
    required this.status,
    required this.history,
    this.weightGrams,
    this.price,
    this.ownerName = '',
    this.ownerPhone = '',
  });

  final String trackCode;
  final String ownerId;
  final String description;
  final ParcelStatus status;
  final Map<ParcelStatus, DateTime> history;
  final int? weightGrams;
  final int? price;
  final String ownerName;
  final String ownerPhone;

  DateTime get createdAt => history[ParcelStatus.registered]!;
}
