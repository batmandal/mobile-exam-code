import 'package:flutter/material.dart';

import '../core/formatters.dart';
import '../models/parcel.dart';
import '../models/parcel_status.dart';

class ParcelDetails extends StatelessWidget {
  const ParcelDetails({super.key, required this.parcel});

  final Parcel parcel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(parcel.status.label, style: textTheme.headlineSmall),
        const SizedBox(height: 4),
        Text(parcel.description, style: textTheme.bodyLarge),
        const SizedBox(height: 20),
        DetailRow(label: 'Жин', value: formatWeight(parcel.weightGrams)),
        DetailRow(label: 'Үнэ', value: formatPrice(parcel.price)),
        const SizedBox(height: 24),
        Text('Төлөвийн түүх', style: textTheme.titleMedium),
        const SizedBox(height: 8),
        for (final status in ParcelStatus.values)
          DetailRow(
            label: status.label,
            value: _dateOf(status),
            isMuted: !parcel.history.containsKey(status),
          ),
      ],
    );
  }

  String _dateOf(ParcelStatus status) {
    final date = parcel.history[status];
    return date == null ? '–' : formatDate(date);
  }
}

class DetailRow extends StatelessWidget {
  const DetailRow({
    super.key,
    required this.label,
    required this.value,
    this.isMuted = false,
  });

  final String label;
  final String value;
  final bool isMuted;

  @override
  Widget build(BuildContext context) {
    final color = isMuted ? Theme.of(context).colorScheme.outline : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: TextStyle(color: color)),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
