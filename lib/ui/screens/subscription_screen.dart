import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Go Pro', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 110),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: LinearGradient(
                colors: [cs.primary.withOpacity(0.20), cs.tertiary.withOpacity(0.10)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              border: Border.all(color: cs.onSurface.withOpacity(0.08)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Pro Plan', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text('\$2.99 / month', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
                const SizedBox(height: 10),
                Text('Unlimited vault + USB protection + no ads', style: TextStyle(color: cs.onSurface.withOpacity(0.75))),
              ],
            ),
          ),
          const SizedBox(height: 12),

          _feature('Unlimited files', Icons.all_inbox_rounded),
          _feature('USB protection (permanent)', Icons.usb_rounded),
          _feature('Ghost mode + Calculator stealth', Icons.visibility_off_rounded),
          _feature('Fragment storage', Icons.call_split_rounded),
          _feature('Emergency lock', Icons.warning_rounded),
          _feature('Remove ads', Icons.block_rounded),

          const SizedBox(height: 16),
          PrimaryButton(
            text: 'Buy with Google Play',
            icon: Icons.payment_rounded,
            onPressed: () {
              // TODO: connect Google Play Billing
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Start purchase flow (TODO)')),
              );
            },
          ),
          const SizedBox(height: 10),
          Text(
            'Payments: Google Pay / Visa / MasterCard via Google Play Billing.',
            textAlign: TextAlign.center,
            style: TextStyle(color: cs.onSurface.withOpacity(0.65)),
          ),
        ],
      ),
    );
  }

  Widget _feature(String text, IconData icon) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(text, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}
