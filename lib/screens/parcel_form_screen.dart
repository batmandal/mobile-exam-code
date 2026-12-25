import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/route_guard.dart';
import '../core/validators.dart';
import '../models/parcel.dart';
import '../providers/parcel_provider.dart';
import '../widgets/dialogs.dart';
import '../widgets/submit_button.dart';

class ParcelFormScreen extends StatefulWidget {
  const ParcelFormScreen({super.key, this.trackCode});

  final String? trackCode;

  @override
  State<ParcelFormScreen> createState() => _ParcelFormScreenState();
}

class _ParcelFormScreenState extends State<ParcelFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _trackCodeController = TextEditingController();
  final _descriptionController = TextEditingController();
  Parcel? _editedParcel;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final trackCode = widget.trackCode;
    if (trackCode == null) return;
    _editedParcel = context.read<ParcelProvider>().findByTrackCode(trackCode);
    _trackCodeController.text = trackCode;
    _descriptionController.text = _editedParcel?.description ?? '';
  }

  @override
  void dispose() {
    _trackCodeController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    final provider = context.read<ParcelProvider>();
    final trackCode = normalizeTrackCode(_trackCodeController.text);
    final description = _descriptionController.text.trim();
    final parcel = _editedParcel;
    final errorMessage = parcel == null
        ? await provider.add(trackCode, description)
        : await provider.edit(parcel, trackCode, description);
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    if (errorMessage == null) {
      context.go(AppRoutes.customerHome);
    } else {
      showMessage(context, errorMessage);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.trackCode != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? 'Ачаа засах' : 'Ачаа нэмэх')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _trackCodeController,
              decoration: const InputDecoration(labelText: 'Трак код'),
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              validator: validateTrackCode,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: 'Барааны тайлбар'),
              maxLines: 3,
              validator: validateDescription,
            ),
            const SizedBox(height: 24),
            SubmitButton(
              label: 'Хадгалах',
              isSubmitting: _isSubmitting,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
