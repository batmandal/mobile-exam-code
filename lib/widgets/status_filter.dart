import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/parcel_status.dart';
import '../providers/parcel_provider.dart';

class StatusFilter extends StatelessWidget {
  const StatusFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ParcelProvider>();
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          _choice(provider, null, 'Бүгд ${provider.parcels.length}'),
          for (final status in ParcelStatus.values)
            _choice(
              provider,
              status,
              '${status.label} ${provider.countByStatus(status)}',
            ),
        ],
      ),
    );
  }

  Widget _choice(ParcelProvider provider, ParcelStatus? status, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        showCheckmark: false,
        selected: provider.statusFilter == status,
        onSelected: (_) => provider.filterByStatus(status),
      ),
    );
  }
}
