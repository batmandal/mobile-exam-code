String formatMoney(int amount) {
  final digits = amount.toString();
  final withCommas = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (match) => ',',
  );
  return '$withCommas₮';
}

String formatPrice(int? price) {
  return price == null ? 'Үнэ бодогдоогүй' : formatMoney(price);
}

String formatWeight(int? weightGrams) {
  if (weightGrams == null) return 'Жинлээгүй';
  final kilograms = (weightGrams / 1000).toStringAsFixed(3);
  return '${kilograms.replaceFirst(RegExp(r'\.?0+$'), '')} кг';
}

String formatDate(DateTime date) {
  String twoDigits(int number) => number.toString().padLeft(2, '0');
  final day = '${date.year}.${twoDigits(date.month)}.${twoDigits(date.day)}';
  return '$day ${twoDigits(date.hour)}:${twoDigits(date.minute)}';
}
