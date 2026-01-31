import 'package:flutter/material.dart';
import 'support_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool backgroundRun = true;
  bool batterySaver = false;
  bool biometrics = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 110),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Optimization', style: TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text('Control battery/RAM and background behavior.', style: TextStyle(color: cs.onSurface.withOpacity(0.75))),
                ],
              ),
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
          Card(
            child: ListTile(
              leading: const Icon(Icons.cleaning_services_rounded),
              title: const Text('RAM optimization', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Free memory & smooth performance'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Run RAM optimization (TODO)')),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.support_agent_rounded),
              title: const Text('Customer support', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Help center / Contact'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen())),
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
    return Card(
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        secondary: Icon(icon),
      ),
    );
  }
}
