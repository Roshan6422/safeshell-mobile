import 'package:flutter/material.dart';
import '../../app/routes.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_field_m3.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _pass2 = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    _pass2.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_pass.text != _pass2.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords do not match')),
      );
      return;
    }
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;
    setState(() => _loading = false);

    // TODO: Firebase createUser
    Navigator.pushReplacementNamed(context, Routes.shell);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Create account', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('Your vault, protected by your keys.', style: TextStyle(color: cs.onSurface.withOpacity(0.75))),
            const SizedBox(height: 18),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextFieldM3(controller: _email, label: 'Email', icon: Icons.mail_rounded),
                    const SizedBox(height: 12),
                    TextFieldM3(controller: _pass, label: 'Password', icon: Icons.lock_rounded, obscure: true),
                    const SizedBox(height: 12),
                    TextFieldM3(controller: _pass2, label: 'Confirm password', icon: Icons.lock_outline_rounded, obscure: true),
                    const SizedBox(height: 16),
                    PrimaryButton(
                      text: _loading ? 'Creating...' : 'Create account',
                      onPressed: _loading ? null : _register,
                      icon: Icons.check_circle_rounded,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),
            Text(
              'By continuing you agree to the Privacy Policy & Terms.',
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurface.withOpacity(0.6)),
            ),
          ],
        ),
      ),
    );
  }
}
