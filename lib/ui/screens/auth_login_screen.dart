import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../security/key_manager.dart';
import '../../services/auth_service.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_field_m3.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();

  final _auth = AuthService();
  final _km = KeyManager();

  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _goNextAfterLogin() async {
    final hasKey = await _km.hasKey();
    if (!mounted) return;

    if (!hasKey) {
      Navigator.pushReplacementNamed(context, Routes.keySetup);
    } else {
      Navigator.pushReplacementNamed(context, Routes.shell);
    }
  }

  Future<void> _login() async {
    final email = _email.text.trim();
    final pass = _pass.text;

    if (email.isEmpty || pass.isEmpty) {
      _snack('Please enter email and password.');
      return;
    }

    try {
      setState(() => _loading = true);

      await _auth.signInEmail(email, pass);

      if (!mounted) return;
      setState(() => _loading = false);

      await _goNextAfterLogin();
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      _snack('Login failed: $e');
    }
  }

  Future<void> _googleLogin() async {
    try {
      setState(() => _loading = true);

      await _auth.signInWithGoogle();

      if (!mounted) return;
      setState(() => _loading = false);

      await _goNextAfterLogin();
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      _snack('Google sign-in failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 20),
          children: [
            _TopBrand(),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: [
                    cs.primary.withOpacity(0.18),
                    Colors.transparent,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(color: cs.onSurface.withOpacity(0.08)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Login',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Access your stealth vault securely.',
                    style: TextStyle(color: cs.onSurface.withOpacity(0.75)),
                  ),
                  const SizedBox(height: 18),
                  TextFieldM3(
                    controller: _email,
                    label: 'Email',
                    icon: Icons.mail_rounded,
                  ),
                  const SizedBox(height: 12),
                  TextFieldM3(
                    controller: _pass,
                    label: 'Password',
                    icon: Icons.lock_rounded,
                    obscure: true,
                  ),
                  const SizedBox(height: 16),

                  PrimaryButton(
                    text: _loading ? 'Signing in...' : 'Continue',
                    onPressed: _loading ? null : _login,
                    icon: Icons.arrow_forward_rounded,
                  ),

                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _loading ? null : _googleLogin,
                          icon: const Icon(Icons.g_mobiledata_rounded),
                          label: Text(_loading ? 'Please wait...' : 'Google'),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),
                  Center(
                    child: TextButton(
                      onPressed: _loading
                          ? null
                          : () => Navigator.pushNamed(context, Routes.register),
                      child: const Text('Create an account'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Tip: Enable biometrics after first login for faster access.',
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurface.withOpacity(0.6)),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(colors: [cs.primary, cs.tertiary]),
          ),
          child: const Icon(Icons.shield_rounded),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'SafeShell',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}
