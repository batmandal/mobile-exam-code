import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/route_guard.dart';
import '../models/parcel.dart';
import '../models/parcel_status.dart';
import '../providers/parcel_provider.dart';
import '../widgets/dialogs.dart';
import '../widgets/message_view.dart';
import '../widgets/parcel_details.dart';

class CustomerParcelScreen extends StatelessWidget {
  const CustomerParcelScreen({super.key, required this.trackCode});

  final String trackCode;

  Future<void> _delete(BuildContext context, Parcel parcel) async {
    final isConfirmed = await confirmAction(
      context,
      title: 'Ачаа устгах уу?',
      message: '${parcel.trackCode} бүртгэл бүрмөсөн устна.',
      confirmLabel: 'Устгах',
    );
    if (!isConfirmed || !context.mounted) return;
    final errorMessage = await context.read<ParcelProvider>().delete(parcel);
    if (!context.mounted) return;
    if (errorMessage == null) {
      context.go(AppRoutes.customerHome);
    } else {
      showMessage(context, errorMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final parcel = context.watch<ParcelProvider>().findByTrackCode(trackCode);
    return Scaffold(
      appBar: AppBar(title: Text(trackCode)),
      body: parcel == null
          ? const MessageView(message: 'Ачаа олдсонгүй')
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                ParcelDetails(parcel: parcel),
                if (parcel.status == ParcelStatus.registered) ...[
                  const SizedBox(height: 24),
                  OutlinedButton(
                    onPressed: () =>
                        context.push(AppRoutes.editParcel(trackCode)),
                    child: const Text('Засах'),
                  ),
                  TextButton(
                    onPressed: () => _delete(context, parcel),
                    child: Text(
                      'Устгах',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}
