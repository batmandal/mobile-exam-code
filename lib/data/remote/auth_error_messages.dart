String authErrorMessage(String code) {
  return switch (code) {
    'email-already-in-use' => 'Энэ утас бүртгэлтэй байна',
    'invalid-credential' ||
    'wrong-password' ||
    'user-not-found' => 'Утас эсвэл нууц үг буруу',
    'weak-password' => 'Нууц үг хэт сул байна',
    'network-request-failed' => 'Интернэт холболтоо шалгана уу',
    'too-many-requests' => 'Хэт олон оролдлого. Түр хүлээнэ үү',
    _ => 'Алдаа гарлаа ($code)',
  };
}
