import 'package:cargo_app/app.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:cargo_app/models/parcel_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'helpers/fake_auth_repository.dart';
import 'helpers/fake_parcel_repository.dart';
import 'helpers/test_parcels.dart';

void main() {
  Future<void> openApp(
    WidgetTester tester,
    AppUser user,
    FakeParcelRepository repository,
  ) async {
    tester.view.physicalSize = const Size(1200, 3000);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      CargoApp(
        authRepository: FakeAuthRepository(savedUser: user),
        parcelRepository: repository,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await tester.pumpAndSettle();
  }

  testWidgets('хэрэглэгч ачаа нэмээд, баталгаажуулж устгана', (tester) async {
    await openApp(tester, testCustomer, FakeParcelRepository());
    expect(find.text('Бүртгүүлсэн ачаа алга'), findsOneWidget);

    await tapText(tester, 'Ачаа нэмэх');
    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, 'abc12345');
    await tester.enterText(fields.last, 'Гутал');
    await tapText(tester, 'Хадгалах');

    await tapText(tester, 'ABC12345');
    await tapText(tester, 'Устгах');
    await tester.tap(find.widgetWithText(TextButton, 'Устгах').last);
    await tester.pumpAndSettle();
    expect(find.text('ABC12345'), findsNothing);
  });

  testWidgets('жинлээгүй ачааг урагшлуулахад алдаа гарна', (tester) async {
    final parcel = buildParcel(status: ParcelStatus.atWarehouse);
    await openApp(tester, testAdmin, FakeParcelRepository([parcel]));

    await tapText(tester, 'TRACK12345');
    await tapText(tester, '«Тээвэрлэж байна» болгох');
    await tapText(tester, 'Солих');
    expect(find.text('Эхлээд жинг бүртгэнэ үү'), findsOneWidget);
  });

  testWidgets('жин оруулахад үнэ бодогдоно', (tester) async {
    final parcel = buildParcel(status: ParcelStatus.atWarehouse);
    await openApp(tester, testAdmin, FakeParcelRepository([parcel]));

    await tapText(tester, 'TRACK12345');
    await tester.enterText(find.byType(TextFormField), '2.5');
    await tester.pump();
    expect(find.text('Үнэ: 6,750₮'), findsOneWidget);
    await tapText(tester, 'Жин бүртгэх');
    expect(find.text('6,750₮'), findsOneWidget);
  });

  testWidgets('админ утсаар хайж, төлвөөр шүүнэ', (tester) async {
    final parcels = [
      buildParcel(trackCode: 'AAAA1111'),
      buildParcel(
        trackCode: 'BBBB2222',
        ownerPhone: '88001122',
        status: ParcelStatus.atWarehouse,
      ),
    ];
    await openApp(tester, testAdmin, FakeParcelRepository(parcels));

    await tester.enterText(find.byType(TextField), '8800');
    await tester.pumpAndSettle();
    expect(find.text('AAAA1111'), findsNothing);
    expect(find.text('BBBB2222'), findsOneWidget);

    await tapText(tester, 'Бүртгүүлсэн 1');
    expect(find.text('Тохирох ачаа алга'), findsOneWidget);
  });

  testWidgets('интернэтгүй үед алдаа, дахин оролдох товч', (tester) async {
    final repository = FakeParcelRepository()
      ..refreshError = 'Интернэт холболтоо шалгана уу';
    await openApp(tester, testCustomer, repository);
    expect(find.text('Интернэт холболтоо шалгана уу'), findsOneWidget);

    repository.refreshError = null;
    await tapText(tester, 'Дахин оролдох');
    expect(find.text('Бүртгүүлсэн ачаа алга'), findsOneWidget);
  });

  testWidgets('хэрэглэгч админы зам руу шууд ороход буцаана', (tester) async {
    await openApp(tester, testCustomer, FakeParcelRepository([buildParcel()]));
    final router = GoRouter.of(tester.element(find.text('Миний ачаа')));
    router.go('/admin/parcels/TRACK12345');
    await tester.pumpAndSettle();
    expect(find.text('Миний ачаа'), findsOneWidget);
  });

  testWidgets('жижиг дэлгэцэнд дэлгэрэнгүй багтана', (tester) async {
    final parcel = buildParcel(status: ParcelStatus.atWarehouse);
    await openApp(tester, testAdmin, FakeParcelRepository([parcel]));
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    await tapText(tester, 'TRACK12345');
    expect(tester.takeException(), isNull);
  });
}
