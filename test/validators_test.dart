import 'package:cargo_app/core/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('утас 8 оронтой, 6–9-өөр эхэлнэ', () {
    expect(validatePhone('99112233'), isNull);
    expect(validatePhone('60000000'), isNull);
    expect(validatePhone('59112233'), isNotNull);
    expect(validatePhone('9911223'), isNotNull);
    expect(validatePhone('991122334'), isNotNull);
    expect(validatePhone('9911223a'), isNotNull);
    expect(validatePhone(null), isNotNull);
  });

  test('нууц үг хамгийн багадаа 6 тэмдэгт', () {
    expect(validatePassword('12345'), isNotNull);
    expect(validatePassword('123456'), isNull);
  });

  test('хоосон нэр болохгүй', () {
    expect(validateName('   '), isNotNull);
    expect(validateName('Бат'), isNull);
  });
}
