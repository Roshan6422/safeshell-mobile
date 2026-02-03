import 'dart:ui';
import 'package:flutter/material.dart';

import 'dashboard_screen.dart';
import 'vault_screen.dart';
import 'subscription_screen.dart';
import 'settings_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _index = 0;

  final _pages = const [
    DashboardScreen(),
    VaultScreen(),
    SubscriptionScreen(),
    SettingsScreen(),
  ];

  void _showAddSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.transparent, // glass
      isScrollControlled: false,
      builder: (_) {
        return _GlassSheet(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 18),
            children: const [
              _AddTile(icon: Icons.image_rounded, title: 'Add Image'),
              _AddTile(icon: Icons.videocam_rounded, title: 'Add Video'),
              _AddTile(icon: Icons.audiotrack_rounded, title: 'Add Audio'),
              _AddTile(icon: Icons.description_rounded, title: 'Add Document'),
              _AddTile(icon: Icons.folder_zip_rounded, title: 'Add ZIP'),
              _AddTile(icon: Icons.android_rounded, title: 'Add APK'),
              _AddTile(icon: Icons.note_alt_rounded, title: 'Add Notes'),
              _AddTile(icon: Icons.contacts_rounded, title: 'Add Contacts'),
              _AddTile(icon: Icons.password_rounded, title: 'Add Password Entry'),
              _AddTile(icon: Icons.lock_person_rounded, title: 'Add Secret File'),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: _pages[_index],

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _UltraFab(
        onPressed: _showAddSheet,
        icon: Icons.add_rounded,
        label: 'Add',
      ),

      // Glass bottom nav
      bottomNavigationBar: _GlassBottomNav(
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          indicatorColor: cs.primary.withOpacity(0.18),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.grid_view_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.lock_rounded),
              label: 'Vault',
            ),
            NavigationDestination(
              icon: Icon(Icons.workspace_premium_rounded),
              label: 'Pro',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_rounded),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}

class _UltraFab extends StatelessWidget {
  final VoidCallback onPressed;
  final IconData icon;
  final String label;

  const _UltraFab({
    required this.onPressed,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            blurRadius: 26,
            spreadRadius: 2,
            // ✅ calmer blue glow
            color: cs.primary.withOpacity(0.14),
          ),
        ],
      ),
      child: FloatingActionButton.extended(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}

class _GlassBottomNav extends StatelessWidget {
  final Widget child;
  const _GlassBottomNav({required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              decoration: BoxDecoration(
                // ✅ slightly more front-surface feel
                color: cs.surface.withOpacity(0.78),

                // ✅ slightly clearer border
                border: Border.all(color: cs.onSurface.withOpacity(0.10)),

                boxShadow: [
                  BoxShadow(
                    blurRadius: 30,
                    spreadRadius: 2,
                    color: Colors.black.withOpacity(0.10),
                  ),
                ],
                borderRadius: BorderRadius.circular(26),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassSheet extends StatelessWidget {
  final Widget child;
  const _GlassSheet({required this.child});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            // ✅ consistent glass surface
            color: cs.surface.withOpacity(0.80),

            // ✅ clearer border
            border: Border.all(color: cs.onSurface.withOpacity(0.10)),

            borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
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

class _AddTile extends StatelessWidget {
  final IconData icon;
  final String title;
  const _AddTile({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        tileColor: cs.surface.withOpacity(0.56),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),

            // ✅ blue-consistent gradient (no tertiary dependence)
            gradient: LinearGradient(
              colors: [
                cs.primary.withOpacity(0.90),
                cs.primary.withOpacity(0.60),
              ],
            ),

            // ✅ softer glow
            boxShadow: [
              BoxShadow(
                blurRadius: 18,
                spreadRadius: 1,
                color: cs.primary.withOpacity(0.12),
              ),
            ],
          ),
          child: Icon(icon, color: cs.onPrimary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: cs.onSurface.withOpacity(0.6),
        ),
        onTap: () {
          Navigator.pop(context);
          // TODO: implement pick + encrypt + store
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$title (TODO: connect)'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }
}
