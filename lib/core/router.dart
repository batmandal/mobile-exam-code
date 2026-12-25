import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../screens/admin_home_screen.dart';
import '../screens/admin_parcel_screen.dart';
import '../screens/customer_home_screen.dart';
import '../screens/customer_parcel_screen.dart';
import '../screens/login_screen.dart';
import '../screens/parcel_form_screen.dart';
import '../screens/register_screen.dart';
import '../screens/splash_screen.dart';
import 'route_guard.dart';

GoRouter createRouter(AuthProvider authProvider) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: authProvider,
    redirect: (context, state) => redirectFor(
      isRestoring: authProvider.isRestoring,
      user: authProvider.user,
      location: state.matchedLocation,
    ),
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.customerHome,
        builder: (context, state) => const CustomerHomeScreen(),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => const ParcelFormScreen(),
          ),
          GoRoute(
            path: 'parcels/:trackCode',
            builder: (context, state) => CustomerParcelScreen(
              trackCode: state.pathParameters['trackCode']!,
            ),
            routes: [
              GoRoute(
                path: 'edit',
                builder: (context, state) => ParcelFormScreen(
                  trackCode: state.pathParameters['trackCode'],
                ),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.adminHome,
        builder: (context, state) => const AdminHomeScreen(),
        routes: [
          GoRoute(
            path: 'parcels/:trackCode',
            builder: (context, state) => AdminParcelScreen(
              trackCode: state.pathParameters['trackCode']!,
            ),
          ),
        ],
      ),
    ],
  );
}
