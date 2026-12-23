import '../models/app_user.dart';

abstract final class AppRoutes {
  static const splash = '/splash';
  static const login = '/login';
  static const register = '/register';
  static const customerHome = '/customer';
  static const adminHome = '/admin';
}

String? redirectFor({
  required bool isRestoring,
  required AppUser? user,
  required String location,
}) {
  if (isRestoring) {
    return location == AppRoutes.splash ? null : AppRoutes.splash;
  }

  if (user == null) {
    final isPublic =
        location == AppRoutes.login || location == AppRoutes.register;
    return isPublic ? null : AppRoutes.login;
  }

  final home = user.isAdmin ? AppRoutes.adminHome : AppRoutes.customerHome;
  final isAllowed = location == home || location.startsWith('$home/');
  return isAllowed ? null : home;
}
