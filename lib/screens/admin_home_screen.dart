import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/route_guard.dart';
import '../providers/parcel_provider.dart';
import '../widgets/parcel_list.dart';
import '../widgets/sign_out_button.dart';
import '../widgets/status_filter.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ParcelProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Бүх ачаа'),
        actions: const [SignOutButton()],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Трак код эсвэл утас',
                prefixIcon: Icon(Icons.search),
              ),
              autocorrect: false,
              onChanged: provider.search,
            ),
          ),
          const StatusFilter(),
          Expanded(
            child: ParcelList(
              parcels: provider.filteredParcels,
              emptyMessage: 'Тохирох ачаа алга',
              showOwner: true,
              onOpen: (parcel) =>
                  context.push(AppRoutes.adminParcel(parcel.trackCode)),
            ),
          ),
        ],
      ),
    );
  }
}
