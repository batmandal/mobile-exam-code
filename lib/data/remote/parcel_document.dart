import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/parcel.dart';
import '../../models/parcel_status.dart';

Map<String, Object?> newParcelDocument({
  required String trackCode,
  required String ownerId,
  required String description,
  Object? registeredAt,
}) {
  return {
    'track_code': trackCode,
    'owner_id': ownerId,
    'description': description,
    'status': ParcelStatus.registered.name,
    'weight_grams': null,
    'price': null,
    'history': {
      ParcelStatus.registered.name:
          registeredAt ?? FieldValue.serverTimestamp(),
    },
  };
}

Parcel parcelFromDocument(Map<String, dynamic> document) {
  final history = document['history'] as Map<String, dynamic>;
  return Parcel(
    trackCode: document['track_code'] as String,
    ownerId: document['owner_id'] as String,
    description: document['description'] as String,
    status: ParcelStatus.values.byName(document['status'] as String),
    weightGrams: document['weight_grams'] as int?,
    price: document['price'] as int?,
    history: {
      for (final MapEntry(key: status, value: changedAt) in history.entries)
        ParcelStatus.values.byName(status): (changedAt as Timestamp).toDate(),
    },
  );
}
