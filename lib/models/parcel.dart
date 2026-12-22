import 'parcel_status.dart';

class Parcel {
  const Parcel({
    required this.id,
    required this.ownerId,
    required this.trackCode,
    required this.description,
    required this.status,
    required this.createdAt,
    this.weightGrams,
    this.price,
  });

  final String id;
  final String ownerId;
  final String trackCode;
  final String description;
  final ParcelStatus status;
  final DateTime createdAt;
  final int? weightGrams;
  final int? price;

  factory Parcel.fromMap(Map<String, Object?> map) {
    return Parcel(
      id: map['id'] as String,
      ownerId: map['owner_id'] as String,
      trackCode: map['track_code'] as String,
      description: map['description'] as String,
      status: ParcelStatus.values.byName(map['status'] as String),
      createdAt: DateTime.parse(map['created_at'] as String),
      weightGrams: map['weight_grams'] as int?,
      price: map['price'] as int?,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'owner_id': ownerId,
      'track_code': trackCode,
      'description': description,
      'status': status.name,
      'created_at': createdAt.toIso8601String(),
      'weight_grams': weightGrams,
      'price': price,
    };
  }
}
