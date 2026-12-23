import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../core/route_guard.dart';
import '../core/validators.dart';
import '../providers/auth_provider.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/submit_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthProvider>().register(
      name: _nameController.text.trim(),
      phone: _phoneController.text.trim(),
      password: _passwordController.text,
    );
  }

  void _openLogin() {
    context.read<AuthProvider>().clearError();
    context.go(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return AuthFormLayout(
      formKey: _formKey,
      title: 'Бүртгүүлэх',
      errorMessage: authProvider.errorMessage,
      children: [
        TextFormField(
          controller: _nameController,
          decoration: const InputDecoration(labelText: 'Нэр'),
          validator: validateName,
        ),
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
          label: 'Бүртгүүлэх',
          isSubmitting: authProvider.isSubmitting,
          onPressed: _submit,
        ),
        TextButton(
          onPressed: authProvider.isSubmitting ? null : _openLogin,
          child: const Text('Бүртгэлтэй юу? Нэвтрэх'),
        ),
      ],
    );
  }
}
