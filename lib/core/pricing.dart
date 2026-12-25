import 'dart:math';

const studentCodeLastDigit = 2;
const tariffPerKg = 2500 + 100 * studentCodeLastDigit;
const minimumPrice = 3000;

int calculatePrice(int weightGrams, {int tariff = tariffPerKg}) {
  final roundedPrice = (weightGrams * tariff + 500) ~/ 1000;
  return max(roundedPrice, minimumPrice);
}
