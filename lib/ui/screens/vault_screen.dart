import 'package:flutter/material.dart';
import '../widgets/section_card.dart';

class VaultScreen extends StatelessWidget {
  const VaultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vault', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 110),
        children: [
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.05,
            children: [
              SectionCard(title: 'Photos', subtitle: 'Encrypted', icon: Icons.image_rounded, onTap: () {}),
              SectionCard(title: 'Videos', subtitle: 'Encrypted', icon: Icons.videocam_rounded, onTap: () {}),
              SectionCard(title: 'Documents', subtitle: 'Encrypted', icon: Icons.description_rounded, onTap: () {}),
              SectionCard(title: 'ZIP Files', subtitle: 'Encrypted', icon: Icons.folder_zip_rounded, onTap: () {}),
            ],
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const Icon(Icons.visibility_off_rounded),
              title: const Text('Visibility Level', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Normal / Semi / Ghost (TODO)'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Visibility Levels (TODO: connect security layer)')),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
