import '../models/app_user.dart';
import '../models/parcel.dart';

abstract interface class ParcelRepository {
  Future<List<Parcel>> loadSaved(AppUser user);

  Future<void> refresh(AppUser user);

  Future<void> add(
    AppUser user, {
    required String trackCode,
    required String description,
  });

  Future<void> edit(
    AppUser user,
    Parcel parcel, {
    required String trackCode,
    required String description,
  });

  Future<void> delete(AppUser user, Parcel parcel);

  Future<void> registerWeight(AppUser user, Parcel parcel, int weightGrams);

  Future<void> advanceStatus(AppUser user, Parcel parcel);
}
