import 'package:cargo_app/core/formatters.dart';
import 'package:cargo_app/core/pricing.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('зааврын жишээ үнэ (тариф 2500₮)', () {
    expect(calculatePrice(2500, tariff: 2500), 6250);
    expect(calculatePrice(1234, tariff: 2500), 3085);
    expect(calculatePrice(500, tariff: 2500), 3000);
  });

  test('миний тариф 2700₮', () {
    expect(tariffPerKg, 2700);
    expect(calculatePrice(2500), 6750);
    expect(calculatePrice(1235), 3335);
    expect(calculatePrice(1), 3000);
  });

  test('үнэ, жинг уншигдахуйц харуулна', () {
    expect(formatMoney(0), '0₮');
    expect(formatMoney(2700000), '2,700,000₮');
    expect(formatWeight(2500), '2.5 кг');
    expect(formatWeight(1000000), '1000 кг');
  });
}
