import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Support', style: TextStyle(fontWeight: FontWeight.w800))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.chat_rounded),
              title: Text('Live chat (TODO)', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('Connect WhatsApp / in-app chat'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.email_rounded),
              title: Text('Email support', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('support@safeshell.app (placeholder)'),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.help_center_rounded),
              title: Text('Help center', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text('FAQs & guides (TODO)'),
            ),
          ),
        ],
      ),
    );
  }
}
