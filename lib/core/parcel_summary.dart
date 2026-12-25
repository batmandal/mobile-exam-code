import '../models/parcel.dart';
import '../models/parcel_status.dart';

List<Parcel> filterParcels(
  List<Parcel> parcels, {
  String searchText = '',
  ParcelStatus? status,
}) {
  final search = searchText.trim().toUpperCase();
  return parcels.where((parcel) {
    final matchesSearch =
        parcel.trackCode.contains(search) || parcel.ownerPhone.contains(search);
    return matchesSearch && (status == null || parcel.status == status);
  }).toList();
}

int countByStatus(List<Parcel> parcels, ParcelStatus status) {
  return parcels.where((parcel) => parcel.status == status).length;
}

int totalUnpaid(List<Parcel> parcels) {
  return parcels
      .where((parcel) => parcel.status != ParcelStatus.delivered)
      .fold(0, (total, parcel) => total + (parcel.price ?? 0));
}
