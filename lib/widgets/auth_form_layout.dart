import 'package:flutter/material.dart';

class AuthFormLayout extends StatelessWidget {
  const AuthFormLayout({
    super.key,
    required this.formKey,
    required this.title,
    required this.errorMessage,
    required this.children,
  });

  final GlobalKey<FormState> formKey;
  final String title;
  final String? errorMessage;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 72, 24, 24),
            children: [
              Text(title, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 32),
              for (final child in children) ...[
                child,
                const SizedBox(height: 16),
              ],
              if (errorMessage != null)
                Text(
                  errorMessage!,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
