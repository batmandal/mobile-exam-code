import 'package:cargo_app/core/app_exception.dart';
import 'package:cargo_app/core/parcel_rules.dart';
import 'package:cargo_app/core/pricing.dart';
import 'package:cargo_app/data/parcel_repository.dart';
import 'package:cargo_app/models/app_user.dart';
import 'package:cargo_app/models/parcel.dart';
import 'package:cargo_app/models/parcel_status.dart';

import 'test_parcels.dart';

class FakeParcelRepository implements ParcelRepository {
  FakeParcelRepository([this.parcels = const []]);

  List<Parcel> parcels;
  String? refreshError;

  @override
  Future<List<Parcel>> loadSaved(AppUser user) async => [
    for (final parcel in parcels)
      if (user.isAdmin || parcel.ownerId == user.id) parcel,
  ];

  @override
  Future<void> refresh(AppUser user) async => _throwIf(refreshError);

  @override
  Future<void> add(
    AppUser user, {
    required String trackCode,
    required String description,
  }) async {
    if (parcels.any((parcel) => parcel.trackCode == trackCode)) {
      throw const AppException('Энэ трак код бүртгэлтэй байна');
    }
    parcels = [...parcels, buildParcel(trackCode: trackCode, ownerId: user.id)];
  }

  @override
  Future<void> edit(
    AppUser user,
    Parcel parcel, {
    required String trackCode,
    required String description,
  }) async {
    _throwIf(checkCanChange(user, parcel));
    _replace(parcel, buildParcel(trackCode: trackCode, ownerId: user.id));
  }

  @override
  Future<void> delete(AppUser user, Parcel parcel) async {
    _throwIf(checkCanChange(user, parcel));
    parcels = parcels.where((other) => other != parcel).toList();
  }

  @override
  Future<void> registerWeight(AppUser user, Parcel parcel, int grams) async {
    _throwIf(checkCanWeigh(user, parcel));
    _replace(
      parcel,
      buildParcel(
        trackCode: parcel.trackCode,
        status: parcel.status,
        weightGrams: grams,
        price: calculatePrice(grams),
      ),
    );
  }

  @override
  Future<void> advanceStatus(AppUser user, Parcel parcel) async {
    final ParcelStatus next = parcel.status.next!;
    _throwIf(checkCanMoveTo(user, parcel, next));
    _replace(
      parcel,
      buildParcel(
        trackCode: parcel.trackCode,
        status: next,
        weightGrams: parcel.weightGrams,
        price: parcel.price,
      ),
    );
  }

  void _replace(Parcel oldParcel, Parcel newParcel) {
    parcels = [
      for (final parcel in parcels) parcel == oldParcel ? newParcel : parcel,
    ];
  }

  void _throwIf(String? message) {
    if (message != null) throw AppException(message);
  }
}
