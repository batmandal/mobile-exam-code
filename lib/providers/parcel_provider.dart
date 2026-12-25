import 'package:flutter/foundation.dart';

import '../core/app_exception.dart';
import '../core/parcel_summary.dart' as summary;
import '../data/parcel_repository.dart';
import '../models/app_user.dart';
import '../models/parcel.dart';
import '../models/parcel_status.dart';

class ParcelProvider extends ChangeNotifier {
  ParcelProvider(this._repository);

  final ParcelRepository _repository;

  AppUser? _user;
  List<Parcel> _parcels = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchText = '';
  ParcelStatus? _statusFilter;

  List<Parcel> get parcels => _parcels;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  ParcelStatus? get statusFilter => _statusFilter;
  int get totalUnpaid => summary.totalUnpaid(_parcels);

  List<Parcel> get filteredParcels => summary.filterParcels(
    _parcels,
    searchText: _searchText,
    status: _statusFilter,
  );

  int countByStatus(ParcelStatus status) {
    return summary.countByStatus(_parcels, status);
  }

  Parcel? findByTrackCode(String trackCode) {
    return _parcels
        .where((parcel) => parcel.trackCode == trackCode)
        .firstOrNull;
  }

  Future<void> changeUser(AppUser? user) async {
    if (user?.id == _user?.id) return;
    _user = user;
    _parcels = [];
    _errorMessage = null;
    _searchText = '';
    _statusFilter = null;
    await load();
  }

  Future<void> load() async {
    final user = _user;
    if (user == null) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    String? errorMessage;
    try {
      await _showSaved(user);
      await _repository.refresh(user);
      await _showSaved(user);
    } on AppException catch (error) {
      errorMessage = error.message;
    } catch (_) {
      errorMessage = 'Ачааны мэдээллийг уншиж чадсангүй';
    }
    if (user.id != _user?.id) return;
    _errorMessage = errorMessage;
    _isLoading = false;
    notifyListeners();
  }

  void search(String text) {
    _searchText = text;
    notifyListeners();
  }

  void filterByStatus(ParcelStatus? status) {
    _statusFilter = status;
    notifyListeners();
  }

  Future<String?> add(String trackCode, String description) {
    return _run(
      (user) =>
          _repository.add(user, trackCode: trackCode, description: description),
    );
  }

  Future<String?> edit(Parcel parcel, String trackCode, String description) {
    return _run(
      (user) => _repository.edit(
        user,
        parcel,
        trackCode: trackCode,
        description: description,
      ),
    );
  }

  Future<String?> delete(Parcel parcel) {
    return _run((user) => _repository.delete(user, parcel));
  }

  Future<String?> registerWeight(Parcel parcel, int weightGrams) {
    return _run(
      (user) => _repository.registerWeight(user, parcel, weightGrams),
    );
  }

  Future<String?> advanceStatus(Parcel parcel) {
    return _run((user) => _repository.advanceStatus(user, parcel));
  }

  Future<String?> _run(Future<void> Function(AppUser user) action) async {
    final user = _user;
    if (user == null) return 'Эхлээд нэвтэрнэ үү';
    try {
      await action(user);
      await _showSaved(user);
      return null;
    } on AppException catch (error) {
      return error.message;
    } catch (_) {
      return 'Алдаа гарлаа. Дахин оролдоно уу';
    }
  }

  Future<void> _showSaved(AppUser user) async {
    final savedParcels = await _repository.loadSaved(user);
    if (user.id != _user?.id) return;
    _parcels = savedParcels;
    notifyListeners();
  }
}
