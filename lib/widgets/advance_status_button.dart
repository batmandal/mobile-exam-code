import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/parcel.dart';
import '../models/parcel_status.dart';
import '../providers/parcel_provider.dart';
import 'dialogs.dart';

class AdvanceStatusButton extends StatefulWidget {
  const AdvanceStatusButton({
    super.key,
    required this.parcel,
    required this.nextStatus,
  });

  final Parcel parcel;
  final ParcelStatus nextStatus;

  @override
  State<AdvanceStatusButton> createState() => _AdvanceStatusButtonState();
}

class _AdvanceStatusButtonState extends State<AdvanceStatusButton> {
  bool _isSubmitting = false;

  Future<void> _advance() async {
    final isConfirmed = await confirmAction(
      context,
      title: 'Төлөв солих уу?',
      message: '«${widget.nextStatus.label}» болгоно. Буцаах боломжгүй.',
      confirmLabel: 'Солих',
    );
    if (!isConfirmed || !mounted) return;
    setState(() => _isSubmitting = true);
    final provider = context.read<ParcelProvider>();
    final errorMessage = await provider.advanceStatus(widget.parcel);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (errorMessage != null) showMessage(context, errorMessage);
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: _isSubmitting ? null : _advance,
      style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
      child: Text(
        _isSubmitting
            ? 'Түр хүлээнэ үү...'
            : '«${widget.nextStatus.label}» болгох',
      ),
    );
  }
}
