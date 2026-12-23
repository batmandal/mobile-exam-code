import 'package:flutter/foundation.dart';

import '../core/app_exception.dart';
import '../data/auth_repository.dart';
import '../models/app_user.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._repository);

  final AuthRepository _repository;

  AppUser? _user;
  bool _isRestoring = true;
  bool _isSubmitting = false;
  String? _errorMessage;

  AppUser? get user => _user;
  bool get isRestoring => _isRestoring;
  bool get isSubmitting => _isSubmitting;
  String? get errorMessage => _errorMessage;

  Future<void> restoreSession() async {
    try {
      _user = await _repository.restoreSession();
    } catch (_) {
      _user = null;
    } finally {
      _isRestoring = false;
      notifyListeners();
    }
  }

  Future<void> signIn({required String phone, required String password}) {
    return _submit(() => _repository.signIn(phone: phone, password: password));
  }

  Future<void> register({
    required String name,
    required String phone,
    required String password,
  }) {
    return _submit(
      () => _repository.register(name: name, phone: phone, password: password),
    );
  }

  Future<void> signOut() async {
    await _repository.signOut();
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> _submit(Future<AppUser> Function() action) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _user = await action();
    } on AppException catch (error) {
      _errorMessage = error.message;
    } catch (_) {
      _errorMessage = 'Алдаа гарлаа. Дахин оролдоно уу';
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
