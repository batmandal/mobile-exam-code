import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../widgets/sign_out_button.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Миний ачаа'),
        actions: const [SignOutButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Text('Сайн байна уу, ${user?.name ?? ''}'),
      ),
    );
  }
}
