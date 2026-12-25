import 'package:cargo_app/models/parcel.dart';
import 'package:cargo_app/models/parcel_status.dart';

import 'fake_auth_repository.dart';

Parcel buildParcel({
  String trackCode = 'TRACK12345',
  String ownerId = 'customer-1',
  ParcelStatus status = ParcelStatus.registered,
  int? weightGrams,
  int? price,
  String ownerPhone = '99112233',
}) {
  return Parcel(
    trackCode: trackCode,
    ownerId: ownerId,
    description: 'Гутал',
    status: status,
    weightGrams: weightGrams,
    price: price,
    ownerName: testCustomer.name,
    ownerPhone: ownerPhone,
    history: {
      for (final passed in ParcelStatus.values.take(status.index + 1))
        passed: DateTime(2026, 12, 22 + passed.index, 10),
    },
  );
}
