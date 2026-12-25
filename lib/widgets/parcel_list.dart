import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/parcel.dart';
import '../providers/parcel_provider.dart';
import 'message_view.dart';
import 'parcel_tile.dart';

class ParcelList extends StatelessWidget {
  const ParcelList({
    super.key,
    required this.parcels,
    required this.emptyMessage,
    required this.onOpen,
    this.showOwner = false,
  });

  final List<Parcel> parcels;
  final String emptyMessage;
  final void Function(Parcel parcel) onOpen;
  final bool showOwner;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ParcelProvider>();
    final errorMessage = provider.errorMessage;

    if (provider.parcels.isEmpty) {
      if (provider.isLoading) {
        return const Center(child: CircularProgressIndicator());
      }
      if (errorMessage != null) {
        return MessageView(message: errorMessage, onRetry: provider.load);
      }
    }

    return RefreshIndicator(
      onRefresh: provider.load,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          if (errorMessage != null) _SavedDataNotice(message: errorMessage),
          if (parcels.isEmpty) MessageView(message: emptyMessage),
          for (final parcel in parcels) ...[
            ParcelTile(
              parcel: parcel,
              showOwner: showOwner,
              onTap: () => onOpen(parcel),
            ),
            const Divider(indent: 20, endIndent: 20),
          ],
        ],
      ),
    );
  }
}

class _SavedDataNotice extends StatelessWidget {
  const _SavedDataNotice({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.errorContainer,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Text('$message. Хадгалсан мэдээллийг харуулж байна.'),
    );
  }
}
