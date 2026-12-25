import 'package:flutter/material.dart';

import '../core/formatters.dart';
import '../models/parcel.dart';

class ParcelTile extends StatelessWidget {
  const ParcelTile({
    super.key,
    required this.parcel,
    required this.onTap,
    required this.showOwner,
  });

  final Parcel parcel;
  final VoidCallback onTap;
  final bool showOwner;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final subtitle = showOwner
        ? '${parcel.ownerName}, ${parcel.ownerPhone}'
        : parcel.description;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(parcel.trackCode, style: textTheme.titleMedium),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(parcel.status.label, style: textTheme.labelLarge),
                Text(formatPrice(parcel.price), style: textTheme.bodyMedium),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
