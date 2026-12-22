import 'package:cargo_app/models/parcel_status.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('төлөв зөвхөн нэг алхам урагшилна', () {
    expect(ParcelStatus.registered.next, ParcelStatus.atWarehouse);
    expect(ParcelStatus.arrivedInUb.next, ParcelStatus.delivered);
  });

  test('олгосон төлөвийн дараа төлөв байхгүй', () {
    expect(ParcelStatus.delivered.next, isNull);
  });
}
