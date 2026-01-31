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
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) {
        return ListView(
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
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      body: _pages[_index],
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddSheet,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add'),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        indicatorColor: cs.primary.withOpacity(0.18),
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.lock_rounded), label: 'Vault'),
          NavigationDestination(icon: Icon(Icons.workspace_premium_rounded), label: 'Pro'),
          NavigationDestination(icon: Icon(Icons.settings_rounded), label: 'Settings'),
        ],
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
    return ListTile(
      leading: CircleAvatar(child: Icon(icon)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () {
        Navigator.pop(context);
        // TODO: implement pick + encrypt + store
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title (TODO: connect)')),
        );
      },
    );
  }
}
