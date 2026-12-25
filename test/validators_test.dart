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

  test('трак код 8–20 латин үсэг, тоо, том үсгээр', () {
    expect(validateTrackCode('abc12345'), isNull);
    expect(normalizeTrackCode(' abc12345 '), 'ABC12345');
    expect(validateTrackCode('ABC1234'), isNotNull);
    expect(validateTrackCode('A' * 21), isNotNull);
    expect(validateTrackCode('ABC-12345'), isNotNull);
    expect(validateTrackCode('АБВ12345'), isNotNull);
  });

  test('жин 0-ээс их, 1000 кг хүртэл', () {
    expect(parseWeightGrams('1.234'), 1234);
    expect(parseWeightGrams('2,5'), 2500);
    expect(parseWeightGrams('1000'), 1000000);
    expect(parseWeightGrams('1000.001'), isNull);
    expect(parseWeightGrams('0'), isNull);
    expect(parseWeightGrams('-1'), isNull);
    expect(parseWeightGrams(''), isNull);
  });
}
