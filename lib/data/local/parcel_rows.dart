import '../../models/parcel.dart';
import '../../models/parcel_status.dart';

typedef Row = Map<String, Object?>;

Row parcelToRow(Parcel parcel) {
  return {
    'track_code': parcel.trackCode,
    'owner_id': parcel.ownerId,
    'description': parcel.description,
    'status': parcel.status.name,
    'weight_grams': parcel.weightGrams,
    'price': parcel.price,
    'created_at': parcel.createdAt.toIso8601String(),
  };
}

List<Row> historyToRows(Parcel parcel) {
  return [
    for (final MapEntry(key: status, value: changedAt)
        in parcel.history.entries)
      {
        'track_code': parcel.trackCode,
        'status': status.name,
        'changed_at': changedAt.toIso8601String(),
      },
  ];
}

List<Parcel> parcelsFromRows(List<Row> parcelRows, List<Row> historyRows) {
  final historyByCode = <String, Map<ParcelStatus, DateTime>>{};
  for (final row in historyRows) {
    final history = historyByCode.putIfAbsent(
      row['track_code'] as String,
      () => {},
    );
    final status = ParcelStatus.values.byName(row['status'] as String);
    history[status] = DateTime.parse(row['changed_at'] as String);
  }
  return [
    for (final row in parcelRows)
      _parcelFromRow(row, historyByCode[row['track_code']] ?? {}),
  ];
}

Parcel _parcelFromRow(Row row, Map<ParcelStatus, DateTime> history) {
  return Parcel(
    trackCode: row['track_code'] as String,
    ownerId: row['owner_id'] as String,
    description: row['description'] as String,
    status: ParcelStatus.values.byName(row['status'] as String),
    history: history,
    weightGrams: row['weight_grams'] as int?,
    price: row['price'] as int?,
    ownerName: row['owner_name'] as String,
    ownerPhone: row['owner_phone'] as String,
  );
}
