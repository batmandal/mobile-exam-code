import 'package:cargo_app/core/route_guard.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers/fake_auth_repository.dart';

void main() {
  String? redirect(AppUser? user, String location, {bool restoring = false}) {
    return redirectFor(isRestoring: restoring, user: user, location: location);
  }

  test('хэрэглэгч админы зам руу орвол буцаана', () {
    expect(redirect(testCustomer, '/admin'), '/customer');
    expect(redirect(testCustomer, '/admin/parcels/1'), '/customer');
    expect(redirect(testCustomer, '/customer'), isNull);
  });

  test('админ өөрийн нүүрэнд үлдэнэ', () {
    expect(redirect(testAdmin, '/admin'), isNull);
    expect(redirect(testAdmin, '/customer'), '/admin');
  });

  test('нэвтрээгүй хүн зөвхөн нэвтрэх, бүртгүүлэх дэлгэц харна', () {
    expect(redirect(null, '/admin'), '/login');
    expect(redirect(null, '/customer'), '/login');
    expect(redirect(null, '/register'), isNull);
  });

  test('нэвтрэлт сэргээж байхад хүлээх дэлгэц харуулна', () {
    expect(redirect(null, '/admin', restoring: true), '/splash');
  });
}
