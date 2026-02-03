import 'dart:ui';
import 'package:flutter/material.dart';

import 'support_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with SingleTickerProviderStateMixin {
  bool backgroundRun = true;
  bool batterySaver = false;
  bool biometrics = false;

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
    _slideUp = Tween<double>(begin: 18, end: 0).animate(
      CurvedAnimation(parent: _c, curve: Curves.easeOutCubic),
    );
    _c.forward();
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: -0.2),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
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
            top: 210,
            right: -20,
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
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 110),
                      children: [
                        // Header card
                        _GlassCard(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Optimization',
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: -0.2,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Control battery/RAM and background behavior.',
                                style: TextStyle(
                                  color: cs.onSurface.withOpacity(0.75),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                        _switchTile(
                          title: 'Background run',
                          subtitle: 'Keep vault services active (recommended)',
                          value: backgroundRun,
                          onChanged: (v) => setState(() => backgroundRun = v),
                          icon: Icons.sync_rounded,
                        ),
                        _switchTile(
                          title: 'Battery saver mode',
                          subtitle: 'Reduce background work',
                          value: batterySaver,
                          onChanged: (v) => setState(() => batterySaver = v),
                          icon: Icons.battery_saver_rounded,
                        ),
                        _switchTile(
                          title: 'Biometric unlock',
                          subtitle: 'Fingerprint / Face (after setup)',
                          value: biometrics,
                          onChanged: (v) => setState(() => biometrics = v),
                          icon: Icons.fingerprint_rounded,
                        ),

                        const SizedBox(height: 10),

                        _GlassCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.cleaning_services_rounded),
                            title: const Text(
                              'RAM optimization',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                            subtitle:
                                const Text('Free memory & smooth performance'),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Run RAM optimization (TODO)'),
                                behavior: SnackBarBehavior.floating,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        _GlassCard(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          child: ListTile(
                            leading: const Icon(Icons.support_agent_rounded),
                            title: const Text(
                              'Customer support',
                              style: TextStyle(fontWeight: FontWeight.w800),
                            ),
                            subtitle: const Text('Help center / Contact'),
                            trailing: const Icon(Icons.chevron_right_rounded),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SupportScreen(),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Subtle blur under appbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Container(
                    height: 74,
                    color: Colors.transparent,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: SwitchListTile(
          value: value,
          onChanged: onChanged,
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
          subtitle: Text(
            subtitle,
            style: TextStyle(color: cs.onSurface.withOpacity(0.72)),
          ),
          secondary: Icon(icon),
        ),
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  const _GlassCard({
    required this.child,
    this.padding = const EdgeInsets.all(16),
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),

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
