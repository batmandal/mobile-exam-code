import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../core/app_exception.dart';
import '../../models/app_user.dart';
import '../../models/user_role.dart';
import '../auth_repository.dart';
import '../local/user_dao.dart';
import 'auth_error_messages.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth, this._firestore, this._userDao);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;
  final UserDao _userDao;

  String _emailFor(String phone) => '$phone@cargo.app';

  @override
  Future<AppUser?> restoreSession() async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return null;
    final savedUser = await _userDao.findById(firebaseUser.uid);
    return savedUser ?? await _downloadUser(firebaseUser.uid);
  }

  @override
  Future<AppUser> signIn({required String phone, required String password}) {
    return _withReadableErrors(() async {
      final credential = await _auth.signInWithEmailAndPassword(
        email: _emailFor(phone),
        password: password,
      );
      return _signOutOnFailure(() => _downloadUser(credential.user!.uid));
    });
  }

  @override
  Future<AppUser> register({
    required String name,
    required String phone,
    required String password,
  }) {
    return _withReadableErrors(() async {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: _emailFor(phone),
        password: password,
      );
      final user = AppUser(
        id: credential.user!.uid,
        name: name,
        phone: phone,
        role: UserRole.customer,
      );
      try {
        await _firestore.doc('users/${user.id}').set(user.toMap());
      } catch (_) {
        await credential.user!.delete();
        rethrow;
      }
      await _userDao.save(user);
      return user;
    });
  }

  @override
  Future<void> signOut() => _auth.signOut();

  Future<AppUser> _downloadUser(String id) async {
    final snapshot = await _firestore.doc('users/$id').get();
    final data = snapshot.data();
    if (data == null) {
      throw const AppException('Хэрэглэгчийн мэдээлэл олдсонгүй');
    }
    final user = AppUser.fromMap(data);
    await _userDao.save(user);
    return user;
  }

  Future<T> _signOutOnFailure<T>(Future<T> Function() action) async {
    try {
      return await action();
    } catch (_) {
      await _auth.signOut();
      rethrow;
    }
  }

  Future<T> _withReadableErrors<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FirebaseException catch (error) {
      throw AppException(authErrorMessage(error.code));
    }
  }
}
