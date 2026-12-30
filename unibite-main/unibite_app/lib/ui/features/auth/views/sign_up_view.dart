import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../view_models/auth_view_model.dart';
import '../widgets/auth_page_shell.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel auth) async {
    if (_password.text != _confirmPassword.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Passwords do not match')));
      return;
    }
    if (_password.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password must be at least 6 characters')),
      );
      return;
    }

    final ok = auth.isBackendEnabled
        ? await auth.signUp(
            email: _email.text,
            password: _password.text,
            firstName: _firstName.text,
            lastName: _lastName.text,
          )
        : await auth.signInDemo();
    if (!mounted) return;
    if (ok) {
      context.go('/home');
      return;
    }
    final err = auth.error;
    if (err != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(err)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthViewModel>();

    return AuthPageShell(
      title: 'Sign Up',
      footer: TextButton(
        onPressed: () => context.go('/login'),
        child: const Text('Already have an account? Sign in'),
      ),
      children: [
        AuthInputField(label: 'First name', controller: _firstName),
        AuthInputField(label: 'Last name', controller: _lastName),
        AuthInputField(
          label: 'Email',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
          fieldKey: const Key('signup_email_field'),
        ),
        AuthInputField(
          label: 'Password',
          controller: _password,
          obscureText: true,
          fieldKey: const Key('signup_password_field'),
        ),
        AuthInputField(
          label: 'Confirm password',
          controller: _confirmPassword,
          obscureText: true,
        ),
        if (auth.error != null) ...[
          Text(auth.error!, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 8),
        ],
        AuthPrimaryButton(
          label: 'Create account',
          busy: auth.busy,
          onPressed: () => _submit(auth),
        ),
        const SizedBox(height: 12),
        AuthGoogleButton(
          busy: auth.busy,
          onPressed: auth.isBackendEnabled
              ? () async {
                  final ok = await auth.signInWithGoogle();
                  if (!context.mounted) return;
                  if (ok) context.go('/home');
                }
              : null,
        ),
      ],
    );
  }
}
