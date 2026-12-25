import 'dart:async';

import 'package:firebase_core/firebase_core.dart';

import '../../core/app_exception.dart';

String firebaseErrorMessage(String code) {
  return switch (code) {
    'email-already-in-use' => 'Энэ утас бүртгэлтэй байна',
    'invalid-credential' ||
    'wrong-password' ||
    'user-not-found' => 'Утас эсвэл нууц үг буруу',
    'weak-password' => 'Нууц үг хэт сул байна',
    'network-request-failed' ||
    'unavailable' ||
    'deadline-exceeded' => 'Интернэт холболтоо шалгана уу',
    'too-many-requests' => 'Хэт олон оролдлого. Түр хүлээнэ үү',
    'permission-denied' => 'Энэ үйлдлийг хийх эрхгүй байна',
    _ => 'Алдаа гарлаа ($code)',
  };
}

Future<T> withReadableErrors<T>(Future<T> Function() action) async {
  try {
    return await action().timeout(const Duration(seconds: 20));
  } on FirebaseException catch (error) {
    throw AppException(firebaseErrorMessage(error.code));
  } on TimeoutException {
    throw const AppException('Интернэт холболтоо шалгана уу');
  }
}
