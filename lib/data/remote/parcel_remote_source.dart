import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/app_exception.dart';
import '../../models/app_user.dart';
import '../../models/parcel.dart';
import 'parcel_document.dart';

typedef Json = Map<String, dynamic>;

class ParcelRemoteSource {
  ParcelRemoteSource(this._firestore);

  static const _fromServer = GetOptions(source: Source.server);

  final FirebaseFirestore _firestore;

  CollectionReference<Json> get _parcels => _firestore.collection('parcels');

  Future<List<Parcel>> fetchParcels({String? ownerId}) async {
    final query = ownerId == null
        ? _parcels
        : _parcels.where('owner_id', isEqualTo: ownerId);
    final snapshot = await query.get(_fromServer);
    return [
      for (final document in snapshot.docs) parcelFromDocument(document.data()),
    ];
  }

  Future<List<AppUser>> fetchUsers() async {
    final snapshot = await _firestore.collection('users').get(_fromServer);
    return [
      for (final document in snapshot.docs) AppUser.fromMap(document.data()),
    ];
  }

  Future<Parcel> fetchParcel(String trackCode) async {
    final snapshot = await _parcels.doc(trackCode).get(_fromServer);
    return parcelFromDocument(snapshot.data()!);
  }

  Future<void> create(String trackCode, Json document) {
    return _firestore.runTransaction((transaction) async {
      await _ensureCodeIsFree(transaction, trackCode);
      transaction.set(_parcels.doc(trackCode), document);
    });
  }

  Future<void> rename(Parcel parcel, String newTrackCode, Json document) {
    return _firestore.runTransaction((transaction) async {
      await _readUnchanged(transaction, parcel);
      await _ensureCodeIsFree(transaction, newTrackCode);
      transaction.delete(_parcels.doc(parcel.trackCode));
      transaction.set(_parcels.doc(newTrackCode), document);
    });
  }

  Future<void> update(Parcel parcel, Json changes) {
    return _firestore.runTransaction((transaction) async {
      await _readUnchanged(transaction, parcel);
      transaction.update(_parcels.doc(parcel.trackCode), changes);
    });
  }

  Future<void> delete(Parcel parcel) {
    return _firestore.runTransaction((transaction) async {
      await _readUnchanged(transaction, parcel);
      transaction.delete(_parcels.doc(parcel.trackCode));
    });
  }

  Future<void> _readUnchanged(Transaction transaction, Parcel parcel) async {
    final snapshot = await transaction.get(_parcels.doc(parcel.trackCode));
    final data = snapshot.data();
    if (data == null) throw const AppException('Ачаа устгагдсан байна');
    final current = parcelFromDocument(data);
    if (current.status != parcel.status ||
        current.weightGrams != parcel.weightGrams) {
      throw const AppException(
        'Ачаа өөрчлөгдсөн байна. Жагсаалтаа шинэчилнэ үү',
      );
    }
  }

  Future<void> _ensureCodeIsFree(Transaction transaction, String code) async {
    const duplicate = AppException('Энэ трак код бүртгэлтэй байна');
    try {
      final snapshot = await transaction.get(_parcels.doc(code));
      if (snapshot.exists) throw duplicate;
    } on FirebaseException catch (error) {
      if (error.code == 'permission-denied') throw duplicate;
      rethrow;
    }
  }
}
