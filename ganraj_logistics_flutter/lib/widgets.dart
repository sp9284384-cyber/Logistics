import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'brand.dart';

/// Text version of the banner logo: navy G, orange L, navy S + wordmark.
class GlsLogo extends StatelessWidget {
  const GlsLogo({super.key, this.size = 26, this.onDark = false});

  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context).textTheme.titleMedium!;
    final main = onDark ? Colors.white : Brand.navy;
    TextStyle mark(Color c) => base.copyWith(
          fontSize: size * 1.5,
          fontWeight: FontWeight.w900,
          fontStyle: FontStyle.italic,
          color: c,
          height: 1,
          letterSpacing: -1,
        );

    return Semantics(
      label: Brand.name,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text.rich(TextSpan(children: [
            TextSpan(text: 'G', style: mark(main)),
            TextSpan(text: 'L', style: mark(Brand.orange)),
            TextSpan(text: 'S', style: mark(main)),
          ])),
          SizedBox(width: size * 0.4),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('GANRAJ',
                  style: base.copyWith(
                    fontSize: size,
                    fontWeight: FontWeight.w900,
                    color: main,
                    height: 1,
                    letterSpacing: 1.5,
                  )),
              SizedBox(height: size * 0.12),
              Text('LOGISTICS SERVICE',
                  style: base.copyWith(
                    fontSize: size * 0.4,
                    fontWeight: FontWeight.w800,
                    color: Brand.orange,
                    height: 1,
                    letterSpacing: 0.6,
                  )),
            ],
          ),
        ],
      ),
    );
  }
}

/// Opens a call, mail, WhatsApp or maps link; tells the user if it fails.
Future<void> openUri(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}
  if (!opened) {
    messenger.showSnackBar(const SnackBar(
      content: Text("Couldn't open that. Call ${Brand.phone} instead."),
    ));
  }
}
