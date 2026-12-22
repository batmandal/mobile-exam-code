import 'package:flutter/material.dart';

import 'core/theme.dart';
import 'screens/start_screen.dart';

class CargoApp extends StatelessWidget {
  const CargoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Карго',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const StartScreen(),
    );
  }
}
