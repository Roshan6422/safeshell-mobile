import 'dart:async';
import 'package:flutter/material.dart';
import '../../app/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final Animation<double> _fade;
  late final Animation<double> _float;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _fade = CurvedAnimation(
      parent: _c,
      curve: const Interval(0.0, 0.45, curve: Curves.easeOut),
    );

    _float = Tween<double>(begin: 0, end: -10).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeInOutCubic),
    );

    _pulse = Tween<double>(begin: 1.0, end: 1.06).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeInOutCubic),
    );

    Timer(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, Routes.login);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          // ✅ Ultra background (blue-dominant + soft depth)
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  cs.primary.withOpacity(0.14),
                  cs.surface,
                  cs.secondary.withOpacity(0.06),
                  cs.primary.withOpacity(0.08),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // ✅ Glow blobs (calmer + consistent hue)
          Positioned(
            top: -90,
            left: -70,
            child: _GlowBlob(color: cs.primary.withOpacity(0.18), size: 260),
          ),
          Positioned(
            bottom: -110,
            right: -70,
            child: _GlowBlob(color: cs.primary.withOpacity(0.12), size: 300),
          ),
          Positioned(
            top: 220,
            right: -40,
            child: _GlowBlob(color: cs.secondary.withOpacity(0.06), size: 180),
          ),

          Center(
            child: AnimatedBuilder(
              animation: _c,
              builder: (_, __) {
                return Opacity(
                  opacity: 0.95,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.translate(
                        offset: Offset(0, _float.value),
                        child: Transform.scale(
                          scale: _pulse.value,
                          child: Container(
                            width: 78,
                            height: 78,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(24),

                              // ✅ Blue-consistent logo gradient
                              gradient: LinearGradient(
                                colors: [
                                  cs.primary.withOpacity(0.92),
                                  cs.primary.withOpacity(0.62),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),

                              // ✅ Softer blue glow
                              boxShadow: [
                                BoxShadow(
                                  blurRadius: 32,
                                  spreadRadius: 2,
                                  color: cs.primary.withOpacity(0.14),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.shield_rounded,
                              size: 40,
                              color: cs.onPrimary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Title fade/slide
                      Opacity(
                        opacity: _fade.value,
                        child: Transform.translate(
                          offset: Offset(0, (1 - _fade.value) * 10),
                          child: const Text(
                            'SafeShell',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),

                      Opacity(
                        opacity: _fade.value,
                        child: Transform.translate(
                          offset: Offset(0, (1 - _fade.value) * 12),
                          child: Text(
                            'Private vault. Stealth mode.',
                            style: TextStyle(
                              color: cs.onSurface.withOpacity(0.75),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Tiny loading indicator (premium feel)
                      Opacity(
                        opacity: _fade.value * 0.9,
                        child: const SizedBox(
                          width: 26,
                          height: 26,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ],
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
