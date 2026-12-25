import 'package:cargo_app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';
import 'helpers/fake_parcel_repository.dart';

void main() {
  Future<void> openApp(WidgetTester tester, FakeAuthRepository repository) {
    return tester
        .pumpWidget(
          CargoApp(
            authRepository: repository,
            parcelRepository: FakeParcelRepository(),
          ),
        )
        .then((_) => tester.pumpAndSettle());
  }

  Future<void> signIn(
    WidgetTester tester,
    String phone,
    String password,
  ) async {
    await tester.enterText(find.widgetWithText(TextFormField, 'Утас'), phone);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Нууц үг'),
      password,
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Нэвтрэх'));
    await tester.pumpAndSettle();
  }

  testWidgets('буруу нууц үгэнд мессеж харуулна', (tester) async {
    await openApp(tester, FakeAuthRepository());
    await signIn(tester, '99112233', 'wrong-password');
    expect(find.text('Утас эсвэл нууц үг буруу'), findsOneWidget);
  });

  testWidgets('роль бүр өөр нүүртэй, гарах товч ажиллана', (tester) async {
    await openApp(tester, FakeAuthRepository());
    await signIn(tester, '90000000', FakeAuthRepository.correctPassword);
    expect(find.text('Бүх ачаа'), findsOneWidget);

    await tester.tap(find.byTooltip('Гарах'));
    await tester.pumpAndSettle();
    await signIn(tester, '99112233', FakeAuthRepository.correctPassword);
    expect(find.text('Миний ачаа'), findsOneWidget);
  });

  testWidgets('апп дахин нээхэд нэвтэрсэн хэвээр', (tester) async {
    await openApp(tester, FakeAuthRepository(savedUser: testCustomer));
    expect(find.text('Миний ачаа'), findsOneWidget);
  });

  testWidgets('давхар утсаар бүртгүүлэхэд алдаа харуулна', (tester) async {
    await openApp(tester, FakeAuthRepository());
    await tester.tap(find.text('Шинээр бүртгүүлэх'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextFormField, 'Нэр'), 'Бат');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Утас'),
      '99112233',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Нууц үг'),
      '123456',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Бүртгүүлэх'));
    await tester.pumpAndSettle();
    expect(find.text('Энэ утас бүртгэлтэй байна'), findsOneWidget);
  });
}
