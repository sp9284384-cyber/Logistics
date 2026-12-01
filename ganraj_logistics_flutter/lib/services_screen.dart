import 'package:flutter/material.dart';

import 'brand.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key, required this.onQuote});

  /// Called with the service title when the user taps "Get a quote".
  final ValueChanged<String> onQuote;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      children: [
        Text(Brand.solution,
            style: text.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        for (final s in services) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Brand.orangeSoft,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(s.icon, color: Brand.orange),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.title,
                          style: text.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(s.detail, style: text.bodyMedium),
                      const SizedBox(height: 4),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          foregroundColor: Brand.navy,
                          minimumSize: const Size(0, 36),
                        ),
                        onPressed: () => onQuote(s.title),
                        child: const Text('Get a quote',
                            style: TextStyle(fontWeight: FontWeight.w800)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
        ],
      ],
    );
  }
}
