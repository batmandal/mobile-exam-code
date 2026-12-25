import 'package:cargo_app/core/parcel_rules.dart';
import 'package:cargo_app/core/parcel_summary.dart';
import 'package:cargo_app/models/parcel_status.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';
import 'helpers/test_parcels.dart';

void main() {
  test('засах, устгах нь зөвхөн эзэнд, «Бүртгүүлсэн» төлөвт', () {
    expect(checkCanChange(testCustomer, buildParcel()), isNull);
    expect(checkCanChange(testAdmin, buildParcel()), isNotNull);
    expect(
      checkCanChange(testCustomer, buildParcel(ownerId: 'other')),
      isNotNull,
    );
    expect(
      checkCanChange(
        testCustomer,
        buildParcel(status: ParcelStatus.atWarehouse),
      ),
      isNotNull,
    );
  });

  test('жинг зөвхөн админ, «Агуулахад ирсэн» төлөвт бүртгэнэ', () {
    final atWarehouse = buildParcel(status: ParcelStatus.atWarehouse);
    expect(checkCanWeigh(testAdmin, atWarehouse), isNull);
    expect(checkCanWeigh(testCustomer, atWarehouse), isNotNull);
    expect(checkCanWeigh(testAdmin, buildParcel()), isNotNull);
  });

  test('төлөвийг алгасах, буцаах, хэрэглэгч солих боломжгүй', () {
    final parcel = buildParcel(status: ParcelStatus.inTransit);
    expect(checkCanMoveTo(testAdmin, parcel, ParcelStatus.arrivedInUb), isNull);
    expect(
      checkCanMoveTo(testAdmin, parcel, ParcelStatus.delivered),
      isNotNull,
    );
    expect(
      checkCanMoveTo(testAdmin, parcel, ParcelStatus.atWarehouse),
      isNotNull,
    );
    expect(
      checkCanMoveTo(testCustomer, parcel, ParcelStatus.arrivedInUb),
      isNotNull,
    );
  });

  test('жингүй ачааг «Тээвэрлэж байна» болгохгүй', () {
    final unweighed = buildParcel(status: ParcelStatus.atWarehouse);
    final weighed = buildParcel(
      status: ParcelStatus.atWarehouse,
      weightGrams: 1000,
    );
    const target = ParcelStatus.inTransit;
    expect(checkCanMoveTo(testAdmin, unweighed, target), isNotNull);
    expect(checkCanMoveTo(testAdmin, weighed, target), isNull);
  });

  test('хайлт, шүүлт, тоо, нийт төлбөр', () {
    final parcels = [
      buildParcel(trackCode: 'AAAA1111', price: 5000),
      buildParcel(trackCode: 'BBBB2222', ownerPhone: '88001122'),
      buildParcel(
        trackCode: 'CCCC3333',
        price: 9000,
        status: ParcelStatus.delivered,
      ),
    ];
    expect(filterParcels(parcels, searchText: 'aaaa'), [parcels[0]]);
    expect(filterParcels(parcels, searchText: '8800'), [parcels[1]]);
    expect(filterParcels(parcels, status: ParcelStatus.delivered), [
      parcels[2],
    ]);
    expect(countByStatus(parcels, ParcelStatus.registered), 2);
    expect(totalUnpaid(parcels), 5000);
  });
}
