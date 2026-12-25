import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/parcel_status.dart';
import '../providers/parcel_provider.dart';
import '../widgets/advance_status_button.dart';
import '../widgets/message_view.dart';
import '../widgets/parcel_details.dart';
import '../widgets/weight_form.dart';

class AdminParcelScreen extends StatelessWidget {
  const AdminParcelScreen({super.key, required this.trackCode});

  final String trackCode;

  @override
  Widget build(BuildContext context) {
    final parcel = context.watch<ParcelProvider>().findByTrackCode(trackCode);
    final nextStatus = parcel?.status.next;
    return Scaffold(
      appBar: AppBar(title: Text(trackCode)),
      body: parcel == null
          ? const MessageView(message: 'Ачаа олдсонгүй')
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                DetailRow(label: 'Эзэн', value: parcel.ownerName),
                DetailRow(label: 'Утас', value: parcel.ownerPhone),
                const Divider(height: 32),
                ParcelDetails(parcel: parcel),
                const SizedBox(height: 24),
                if (parcel.status == ParcelStatus.atWarehouse) ...[
                  WeightForm(parcel: parcel),
                  const SizedBox(height: 12),
                ],
                if (nextStatus != null)
                  AdvanceStatusButton(parcel: parcel, nextStatus: nextStatus),
              ],
            ),
    );
  }
}
