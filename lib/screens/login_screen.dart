import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/route_guard.dart';
import '../core/validators.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/submit_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthProvider>().signIn(
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _openRegister() {
    context.read<AuthProvider>().clearError();
    context.go(AppRoutes.register);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return AuthFormLayout(
      formKey: _formKey,
      title: 'Нэвтрэх',
      errorMessage: authProvider.errorMessage,
      children: [
        TextFormField(
          controller: _phoneController,
          decoration: const InputDecoration(labelText: 'Утас'),
          keyboardType: TextInputType.phone,
          validator: validatePhone,
        ),
        TextFormField(
          controller: _passwordController,
          decoration: const InputDecoration(labelText: 'Нууц үг'),
          obscureText: true,
          validator: validatePassword,
        ),
        SubmitButton(
          label: 'Нэвтрэх',
          isSubmitting: authProvider.isSubmitting,
          onPressed: _submit,
        ),
        TextButton(
          onPressed: authProvider.isSubmitting ? null : _openRegister,
          child: const Text('Шинээр бүртгүүлэх'),
        ),
      ],
    );
  }
}
