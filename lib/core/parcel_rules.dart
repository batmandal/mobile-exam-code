import '../models/app_user.dart';
import '../models/parcel.dart';
import '../models/parcel_status.dart';

String? checkCanChange(AppUser user, Parcel parcel) {
  if (user.isAdmin || user.id != parcel.ownerId) {
    return 'Зөвхөн өөрийн ачааг засах, устгах боломжтой';
  }
  if (parcel.status != ParcelStatus.registered) {
    return 'Зөвхөн «Бүртгүүлсэн» төлөвтэй ачааг засах, устгах боломжтой';
  }
  return null;
}

String? checkCanWeigh(AppUser user, Parcel parcel) {
  if (!user.isAdmin) return 'Зөвхөн админ жин бүртгэнэ';
  if (parcel.status != ParcelStatus.atWarehouse) {
    return 'Жинг зөвхөн «Агуулахад ирсэн» төлөвт бүртгэнэ';
  }
  return null;
}

String? checkCanMoveTo(AppUser user, Parcel parcel, ParcelStatus target) {
  if (!user.isAdmin) return 'Зөвхөн админ төлөв солино';
  if (parcel.status.next != target) {
    return 'Төлөвийг зөвхөн нэг алхам урагшлуулна';
  }
  if (target == ParcelStatus.inTransit && parcel.weightGrams == null) {
    return 'Эхлээд жинг бүртгэнэ үү';
  }
  return null;
}
