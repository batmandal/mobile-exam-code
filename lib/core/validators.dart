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
