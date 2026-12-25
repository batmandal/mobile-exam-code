import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/router.dart';
import 'core/theme.dart';
import 'data/auth_repository.dart';
import 'data/parcel_repository.dart';
import 'providers/auth_provider.dart';
import 'providers/parcel_provider.dart';

class CargoApp extends StatefulWidget {
  const CargoApp({
    super.key,
    required this.authRepository,
    required this.parcelRepository,
  });

  final AuthRepository authRepository;
  final ParcelRepository parcelRepository;

  @override
  State<CargoApp> createState() => _CargoAppState();
}

class _CargoAppState extends State<CargoApp> {
  late final AuthProvider _authProvider;
  late final ParcelProvider _parcelProvider;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _parcelProvider = ParcelProvider(widget.parcelRepository);
    _authProvider = AuthProvider(widget.authRepository)
      ..addListener(_loadParcelsOfUser)
      ..restoreSession();
    _router = createRouter(_authProvider);
  }

  void _loadParcelsOfUser() => _parcelProvider.changeUser(_authProvider.user);

  @override
  void dispose() {
    _router.dispose();
    _authProvider.dispose();
    _parcelProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: _authProvider),
        ChangeNotifierProvider.value(value: _parcelProvider),
      ],
      child: MaterialApp.router(
        title: 'Карго',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        routerConfig: _router,
      ),
    );
  }
}
