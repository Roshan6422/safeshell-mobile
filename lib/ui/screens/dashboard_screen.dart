import 'package:flutter/material.dart';
import 'profile_screen.dart';
import 'support_screen.dart';
import '../widgets/section_card.dart';
import '../widgets/stat_chip.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard', style: TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_rounded),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 110),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                colors: [cs.primary.withOpacity(0.18), cs.tertiary.withOpacity(0.10)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: cs.onSurface.withOpacity(0.08)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('SafeShell', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('Plan: FREE • USB Protect: 7-day trial', style: TextStyle(color: cs.onSurface.withOpacity(0.75))),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: const [
                    StatChip(label: 'Images 10', icon: Icons.image_rounded),
                    StatChip(label: 'Videos 10', icon: Icons.videocam_rounded),
                    StatChip(label: 'Docs 10', icon: Icons.description_rounded),
                    StatChip(label: 'ZIP 10', icon: Icons.folder_zip_rounded),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          const Text('Quick panels', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.15,
            children: [
              SectionCard(
                title: 'Security Logs',
                subtitle: 'Attempt history',
                icon: Icons.shield_rounded,
                onTap: () => _snack(context, 'Open Security Logs (TODO)'),
              ),
              SectionCard(
                title: 'Device Manager',
                subtitle: 'Sessions & lock',
                icon: Icons.devices_rounded,
                onTap: () => _snack(context, 'Open Device Manager (TODO)'),
              ),
              SectionCard(
                title: 'Backup',
                subtitle: 'Encrypted export',
                icon: Icons.cloud_upload_rounded,
                onTap: () => _snack(context, 'Open Backup (TODO)'),
              ),
              SectionCard(
                title: 'Support',
                subtitle: 'Chat / Email',
                icon: Icons.support_agent_rounded,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SupportScreen())),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Ads placeholder (replace with AdMob banner widget later)
          Card(
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  'Ad Banner Placeholder',
                  style: TextStyle(color: cs.onSurface.withOpacity(0.7), fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _snack(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
