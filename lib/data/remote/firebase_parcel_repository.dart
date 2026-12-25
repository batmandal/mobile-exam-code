import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/app_exception.dart';
import '../../core/parcel_rules.dart';
import '../../core/pricing.dart';
import '../../models/app_user.dart';
import '../../models/parcel.dart';
import '../local/parcel_dao.dart';
import '../local/user_dao.dart';
import '../parcel_repository.dart';
import 'firebase_errors.dart';
import 'parcel_document.dart';
import 'parcel_remote_source.dart';

class FirebaseParcelRepository implements ParcelRepository {
  FirebaseParcelRepository(this._remote, this._parcelDao, this._userDao);

  final ParcelRemoteSource _remote;
  final ParcelDao _parcelDao;
  final UserDao _userDao;

  String? _ownerIdFor(AppUser user) => user.isAdmin ? null : user.id;

  @override
  Future<List<Parcel>> loadSaved(AppUser user) {
    return _parcelDao.findAll(ownerId: _ownerIdFor(user));
  }

  @override
  Future<void> refresh(AppUser user) {
    return withReadableErrors(() async {
      final ownerId = _ownerIdFor(user);
      final parcels = await _remote.fetchParcels(ownerId: ownerId);
      final users = user.isAdmin ? await _remote.fetchUsers() : [user];
      for (final owner in users) {
        await _userDao.save(owner);
      }
      await _parcelDao.replaceAll(parcels, ownerId: ownerId);
    });
  }

  @override
  Future<void> add(
    AppUser user, {
    required String trackCode,
    required String description,
  }) {
    return withReadableErrors(() async {
      final document = newParcelDocument(
        trackCode: trackCode,
        ownerId: user.id,
        description: description,
      );
      await _remote.create(trackCode, document);
      await _saveLatest(trackCode);
    });
  }

  @override
  Future<void> edit(
    AppUser user,
    Parcel parcel, {
    required String trackCode,
    required String description,
  }) {
    _throwIfForbidden(checkCanChange(user, parcel));
    return withReadableErrors(() async {
      if (trackCode == parcel.trackCode) {
        await _remote.update(parcel, {'description': description});
      } else {
        final document = newParcelDocument(
          trackCode: trackCode,
          ownerId: user.id,
          description: description,
          registeredAt: Timestamp.fromDate(parcel.createdAt),
        );
        await _remote.rename(parcel, trackCode, document);
        await _parcelDao.delete(parcel.trackCode);
      }
      await _saveLatest(trackCode);
    });
  }

  @override
  Future<void> delete(AppUser user, Parcel parcel) {
    _throwIfForbidden(checkCanChange(user, parcel));
    return withReadableErrors(() async {
      await _remote.delete(parcel);
      await _parcelDao.delete(parcel.trackCode);
    });
  }

  @override
  Future<void> registerWeight(AppUser user, Parcel parcel, int weightGrams) {
    _throwIfForbidden(checkCanWeigh(user, parcel));
    return withReadableErrors(() async {
      await _remote.update(parcel, {
        'weight_grams': weightGrams,
        'price': calculatePrice(weightGrams),
      });
      await _saveLatest(parcel.trackCode);
    });
  }

  @override
  Future<void> advanceStatus(AppUser user, Parcel parcel) {
    final nextStatus = parcel.status.next;
    if (nextStatus == null) throw const AppException('Ачаа олгогдсон байна');
    _throwIfForbidden(checkCanMoveTo(user, parcel, nextStatus));
    return withReadableErrors(() async {
      await _remote.update(parcel, {
        'status': nextStatus.name,
        'history.${nextStatus.name}': FieldValue.serverTimestamp(),
      });
      await _saveLatest(parcel.trackCode);
    });
  }

  Future<void> _saveLatest(String trackCode) async {
    await _parcelDao.save(await _remote.fetchParcel(trackCode));
  }

  void _throwIfForbidden(String? errorMessage) {
    if (errorMessage != null) throw AppException(errorMessage);
  }
}
