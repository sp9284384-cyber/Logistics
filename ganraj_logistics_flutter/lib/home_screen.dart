import 'package:flutter/material.dart';

import 'brand.dart';
import 'widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _Hero(onContact: onContact),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(Brand.promise,
                  style: text.titleLarge
                      ?.copyWith(fontWeight: FontWeight.w800)),
              const SizedBox(height: 20),
              const IntrinsicHeight(
                child: Row(
                  children: [
                    Expanded(
                        child: _Pillar(Icons.verified_user_outlined, 'Safe')),
                    VerticalDivider(width: 1),
                    Expanded(child: _Pillar(Icons.schedule, 'On time')),
                    VerticalDivider(width: 1),
                    Expanded(
                        child: _Pillar(Icons.handshake_outlined, 'Trusted')),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text('What you get',
              style:
                  text.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 8),
        for (final s in strengths)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: Brand.mist,
                    foregroundColor: Brand.navy,
                    child: Icon(s.icon),
                  ),
                  title: Text(s.title,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                const Divider(),
              ],
            ),
          ),
        const SizedBox(height: 32),
        Container(
          width: double.infinity,
          color: Brand.orange,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(Brand.motto,
                  style: text.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w800,
                  )),
              const SizedBox(height: 8),
              Text(Brand.needs,
                  style: text.bodyMedium?.copyWith(color: Colors.white)),
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Brand.navy),
                onPressed: onContact,
                child: const Text('Contact us today'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.onContact});

  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final text = Theme.of(context).textTheme;

    return Stack(
      children: [
        // Diagonal navy/orange split, echoing the banner.
        const Positioned.fill(
          child: ClipPath(
            clipper: _Slant(rightRise: 30, leftRise: 0),
            child: ColoredBox(color: Brand.orange),
          ),
        ),
        const Positioned.fill(
          child: ClipPath(
            clipper: _Slant(rightRise: 46, leftRise: 14),
            child: ColoredBox(color: Brand.navy),
          ),
        ),
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, top + 24, 24, 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const GlsLogo(size: 26, onDark: true),
                const SizedBox(height: 36),
                Text('Reliable transport.\nOn time.\nEvery time.',
                    style: text.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      height: 1.12,
                    )),
                const SizedBox(height: 12),
                Text(Brand.solution,
                    style: text.bodyLarge
                        ?.copyWith(color: const Color(0xE6FFFFFF))),
                const SizedBox(height: 24),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                          backgroundColor: Brand.orange),
                      onPressed: () => openUri(context, Brand.callUri),
                      icon: const Icon(Icons.call),
                      label: const Text('Call now'),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                      ),
                      onPressed: onContact,
                      child: const Text('Get a quote'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Slant extends CustomClipper<Path> {
  const _Slant({required this.rightRise, required this.leftRise});

  final double rightRise;
  final double leftRise;

  @override
  Path getClip(Size size) => Path()
    ..lineTo(size.width, 0)
    ..lineTo(size.width, size.height - rightRise)
    ..lineTo(0, size.height - leftRise)
    ..close();

  @override
  bool shouldReclip(covariant _Slant old) =>
      old.rightRise != rightRise || old.leftRise != leftRise;
}

class _Pillar extends StatelessWidget {
  const _Pillar(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Brand.navy),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontWeight: FontWeight.w800)),
      ],
    );
  }
}
