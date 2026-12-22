import 'parcel_status.dart';

class StatusChange {
  const StatusChange({
    required this.parcelId,
    required this.status,
    required this.changedAt,
  });

  final String parcelId;
  final ParcelStatus status;
  final DateTime changedAt;

  factory StatusChange.fromMap(Map<String, Object?> map) {
    return StatusChange(
      parcelId: map['parcel_id'] as String,
      status: ParcelStatus.values.byName(map['status'] as String),
      changedAt: DateTime.parse(map['changed_at'] as String),
    );
  }

  Map<String, Object?> toMap() {
    return {
      'parcel_id': parcelId,
      'status': status.name,
      'changed_at': changedAt.toIso8601String(),
    };
  }
}
