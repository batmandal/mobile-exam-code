import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/formatters.dart';
import '../core/pricing.dart';
import '../core/validators.dart';
import '../models/parcel.dart';
import '../providers/parcel_provider.dart';
import 'dialogs.dart';
import 'submit_button.dart';

class WeightForm extends StatefulWidget {
  const WeightForm({super.key, required this.parcel});

  final Parcel parcel;

  @override
  State<WeightForm> createState() => _WeightFormState();
}

class _WeightFormState extends State<WeightForm> {
  final _formKey = GlobalKey<FormState>();
  final _weightController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _isSubmitting = true);
    final errorMessage = await context.read<ParcelProvider>().registerWeight(
      widget.parcel,
      parseWeightGrams(_weightController.text)!,
    );
    if (!mounted) return;
    setState(() => _isSubmitting = false);
    showMessage(context, errorMessage ?? 'Жин бүртгэгдлээ');
  }

  @override
  Widget build(BuildContext context) {
    final weightGrams = parseWeightGrams(_weightController.text);
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _weightController,
            decoration: InputDecoration(
              labelText: 'Жин (кг)',
              helperText: weightGrams == null
                  ? '1 кг = ${formatMoney(tariffPerKg)}'
                  : 'Үнэ: ${formatMoney(calculatePrice(weightGrams))}',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: validateWeight,
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          SubmitButton(
            label: 'Жин бүртгэх',
            isSubmitting: _isSubmitting,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
