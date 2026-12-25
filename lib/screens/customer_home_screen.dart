import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/formatters.dart';
import '../core/route_guard.dart';
import '../providers/parcel_provider.dart';
import '../widgets/parcel_list.dart';
import '../widgets/sign_out_button.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ParcelProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Миний ачаа'),
        actions: const [SignOutButton()],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.addParcel),
        label: const Text('Ачаа нэмэх'),
        icon: const Icon(Icons.add),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _UnpaidTotal(amount: provider.totalUnpaid),
          Expanded(
            child: ParcelList(
              parcels: provider.parcels,
              emptyMessage: 'Бүртгүүлсэн ачаа алга',
              onOpen: (parcel) =>
                  context.push(AppRoutes.customerParcel(parcel.trackCode)),
            ),
          ),
        ],
      ),
    );
  }
}

class _UnpaidTotal extends StatelessWidget {
  const _UnpaidTotal({required this.amount});

  final int amount;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Нийт төлбөр', style: textTheme.bodyMedium),
          Text(formatMoney(amount), style: textTheme.displaySmall),
        ],
      ),
    );
  }
}
