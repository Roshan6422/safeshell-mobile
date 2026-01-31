import 'package:flutter/material.dart';
import '../../security/key_manager.dart';
import '../../app/routes.dart';

class KeySetupScreen extends StatefulWidget {
  const KeySetupScreen({super.key});

  @override
  State<KeySetupScreen> createState() => _KeySetupScreenState();
}

class _KeySetupScreenState extends State<KeySetupScreen> {
  final _km = KeyManager();
  final _manual = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _manual.dispose();
    super.dispose();
  }

  Future<void> _auto() async {
    setState(() => _saving = true);
    await _km.generateAndStoreKey();
    if (!mounted) return;
    setState(() => _saving = false);
    Navigator.pushReplacementNamed(context, Routes.shell);
  }

  Future<void> _manualSave() async {
    try {
      setState(() => _saving = true);
      await _km.storeManualKey(_manual.text.trim());
      if (!mounted) return;
      setState(() => _saving = false);
      Navigator.pushReplacementNamed(context, Routes.shell);
    } catch (e) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Key error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Key Setup')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text('Set up your private key. This protects your vault.',
                style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: _saving ? null : _auto,
              icon: const Icon(Icons.auto_fix_high),
              label: Text(_saving ? 'Working...' : 'Generate Auto Key'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _manual,
              decoration: const InputDecoration(
                labelText: 'Enter Manual Key (base64)',
                prefixIcon: Icon(Icons.key),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _saving ? null : _manualSave,
              icon: const Icon(Icons.save),
              label: const Text('Save Manual Key'),
            ),
          ],
        ),
      ),
    );
  }
}
