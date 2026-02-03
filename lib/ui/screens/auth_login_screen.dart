import 'dart:ui';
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

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _email = TextEditingController();
  final _pass = TextEditingController();

  final _auth = AuthService();
  final _km = KeyManager();

  bool _loading = false;

  // ultra entrance anim
  late final AnimationController _c;
  late final Animation<double> _fade;
  late final Animation<double> _slideUp;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );

    _fade = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
    _slideUp = Tween<double>(begin: 22, end: 0).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOutCubic),
    );

    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
      ),
    );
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
      body: Stack(
        children: [
          // ✅ Ultra gradient background (blue-dominant + soft depth)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  cs.primary.withOpacity(0.14), // light blue dominance
                  cs.surface,
                  cs.secondary.withOpacity(0.06), // soft depth
                  cs.primary.withOpacity(0.08), // dark-blue hint
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // ✅ Glow blobs (calmer, consistent hue)
          Positioned(
            top: -70,
            left: -45,
            child: _GlowBlob(color: cs.primary.withOpacity(0.16), size: 220),
          ),
          Positioned(
            bottom: -90,
            right: -50,
            child: _GlowBlob(color: cs.primary.withOpacity(0.10), size: 260),
          ),
          Positioned(
            top: 170,
            right: -25,
            child: _GlowBlob(color: cs.secondary.withOpacity(0.06), size: 160),
          ),

          SafeArea(
            child: AnimatedBuilder(
              animation: _c,
              builder: (_, __) {
                return Opacity(
                  opacity: _fade.value,
                  child: Transform.translate(
                    offset: Offset(0, _slideUp.value),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 26, 20, 20),
                      children: [
                        const _TopBrand(),
                        const SizedBox(height: 22),

                        // ✅ Glass card (same content inside) - slightly cleaner
                        _GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Access your stealth vault securely.',
                                style: TextStyle(
                                  color: cs.onSurface.withOpacity(0.75),
                                ),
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

                              // Your PrimaryButton unchanged
                              PrimaryButton(
                                text: _loading ? 'Signing in...' : 'Continue',
                                onPressed: _loading ? null : _login,
                                icon: Icons.arrow_forward_rounded,
                              ),

                              const SizedBox(height: 10),

                              // Ultra styled Google button wrapper (still OutlinedButton)
                              Row(
                                children: [
                                  Expanded(
                                    child: _UltraOutlinedWrapper(
                                      child: OutlinedButton.icon(
                                        onPressed: _loading ? null : _googleLogin,
                                        icon: const Icon(Icons.g_mobiledata_rounded),
                                        label: Text(
                                          _loading ? 'Please wait...' : 'Google',
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              Center(
                                child: TextButton(
                                  onPressed: _loading
                                      ? null
                                      : () => Navigator.pushNamed(
                                            context,
                                            Routes.register,
                                          ),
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
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TopBrand extends StatelessWidget {
  const _TopBrand();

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

            // ✅ Blue-consistent gradient (no random tertiary)
            gradient: LinearGradient(
              colors: [
                cs.primary,
                cs.primary.withOpacity(0.65),
              ],
            ),

            // ✅ Softer glow
            boxShadow: [
              BoxShadow(
                blurRadius: 24,
                spreadRadius: 1,
                color: cs.primary.withOpacity(0.14),
              ),
            ],
          ),
          child: Icon(Icons.shield_rounded, color: cs.onPrimary),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'SafeShell',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),

            // ✅ Slightly more front-surface feel
            color: cs.surface.withOpacity(0.78),

            // ✅ Slightly clearer border
            border: Border.all(color: cs.onSurface.withOpacity(0.10)),

            boxShadow: [
              BoxShadow(
                blurRadius: 30,
                spreadRadius: 2,
                color: Colors.black.withOpacity(0.10),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class _GlowBlob extends StatelessWidget {
  final Color color;
  final double size;
  const _GlowBlob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, Colors.transparent],
          ),
        ),
      ),
    );
  }
}

class _UltraOutlinedWrapper extends StatelessWidget {
  final Widget child;
  const _UltraOutlinedWrapper({required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Theme(
      data: Theme.of(context).copyWith(
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            side: BorderSide(color: cs.onSurface.withOpacity(0.14)),
            backgroundColor: cs.surface.withOpacity(0.55),
            foregroundColor: cs.onSurface,
          ),
        ),
      ),
      child: child,
    );
  }
}
