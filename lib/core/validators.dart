String? validateName(String? value) {
  if ((value ?? '').trim().isEmpty) return 'Нэрээ оруулна уу';
  return null;
}

String? validatePhone(String? value) {
  final isValid = RegExp(r'^[6-9][0-9]{7}$').hasMatch((value ?? '').trim());
  return isValid ? null : 'Утас 8 оронтой, 6–9-өөр эхэлнэ';
}

String? validatePassword(String? value) {
  if ((value ?? '').length < 6) return 'Нууц үг хамгийн багадаа 6 тэмдэгт';
  return null;
}

String normalizeTrackCode(String value) => value.trim().toUpperCase();

String? validateTrackCode(String? value) {
  final trackCode = normalizeTrackCode(value ?? '');
  final isValid = RegExp(r'^[A-Z0-9]{8,20}$').hasMatch(trackCode);
  return isValid ? null : '8–20 тэмдэгт, зөвхөн латин үсэг, тоо';
}

String? validateDescription(String? value) {
  final length = (value ?? '').trim().length;
  if (length == 0) return 'Барааны тайлбар оруулна уу';
  if (length > 200) return 'Тайлбар 200 тэмдэгтээс хэтрэхгүй';
  return null;
}

int? parseWeightGrams(String? value) {
  final text = (value ?? '').trim().replaceAll(',', '.');
  if (!RegExp(r'^\d{1,4}(\.\d{1,3})?$').hasMatch(text)) return null;
  final weightGrams = (double.parse(text) * 1000).round();
  return weightGrams > 0 && weightGrams <= 1000000 ? weightGrams : null;
}

String? validateWeight(String? value) {
  final isValid = parseWeightGrams(value) != null;
  return isValid ? null : '0-ээс их, 1000 кг хүртэл (жишээ: 2.5)';
}
