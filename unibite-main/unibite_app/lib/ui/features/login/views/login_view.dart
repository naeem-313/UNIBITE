import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../auth/view_models/auth_view_model.dart';
import '../../auth/widgets/auth_page_shell.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel auth) async {
    final ok = auth.isBackendEnabled
        ? await auth.signIn(
            email: _emailController.text,
            password: _passwordController.text,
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
      title: 'Login',
      footer: TextButton(
        onPressed: () => context.go('/signup'),
        child: const Text('New here? Create an account'),
      ),
      children: [
        if (!auth.isBackendEnabled)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              'Demo mode: Supabase not configured — tap Login to continue.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        AuthInputField(
          label: 'username',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          fieldKey: const Key('email_field'),
        ),
        AuthInputField(
          label: 'password',
          controller: _passwordController,
          obscureText: true,
          fieldKey: const Key('password_field'),
        ),
        if (auth.error != null) ...[
          Text(auth.error!, style: const TextStyle(color: Colors.red)),
          const SizedBox(height: 8),
        ],
        AuthPrimaryButton(
          label: 'Login',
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
                  if (ok) {
                    context.go('/home');
                  } else if (auth.error != null) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(auth.error!)));
                  }
                }
              : null,
        ),
      ],
    );
  }
}
