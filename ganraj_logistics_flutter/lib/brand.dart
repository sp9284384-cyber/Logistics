import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

/// Everything below is taken from the Ganraj Logistics Service banner.
class Brand {
  Brand._();

  // Colours sampled from the banner: deep navy and signal orange.
  static const navy = Color(0xFF0B2559);
  static const orange = Color(0xFFF26A1B);
  static const ink = Color(0xFF1A2540);
  static const mist = Color(0xFFF1F4F9);
  static const line = Color(0xFFDCE2EE);
  static const orangeSoft = Color(0x26F26A1B);

  static const name = 'Ganraj Logistics Service';
  static const tagline = 'Reliable transport. On time. Every time.';
  static const solution = 'A complete logistics & transport solution';
  static const promise = 'Your cargo, our responsibility';
  static const motto = 'Moving Together, Growing Together';
  static const needs = 'For all your transport & logistics needs';

  static const owner = 'Trilok Mishra';
  static const phone = '8108767159';
  static const email = 'ganrajlogisticsservice@gmail.com';
  static const gst = '27CKNPM3074P2ZB';
  static const address =
      '5, F506, Tulsi Aadvik, Tulsi City Road, Vinayak Medical and General Store, '
      'Kharvai, Badlapur, Thane, Maharashtra - 421503';

  static Uri get callUri => Uri(scheme: 'tel', path: '+91$phone');
  static Uri get mailUri => Uri(scheme: 'mailto', path: email);
  static Uri get mapsUri => Uri.https(
      'www.google.com', '/maps/search/', {'api': '1', 'query': address});
  static Uri whatsappUri([String? message]) => Uri.parse(
      'https://wa.me/91$phone${message == null ? '' : '?text=${Uri.encodeComponent(message)}'}');
}

class Service {
  const Service(this.icon, this.title, this.detail);
  final IconData icon;
  final String title;
  final String detail;
}

const services = <Service>[
  Service(Icons.local_shipping, 'Full Truck Load (FTL)',
      'A whole truck for your consignment.'),
  Service(Icons.local_shipping_outlined, 'Part Load Service',
      'Ship smaller loads without booking a full truck.'),
  Service(Icons.warehouse_outlined, 'Warehousing & Storage',
      'Storage for your goods before and after transit.'),
  Service(Icons.assignment_turned_in_outlined, 'Door to Door Delivery',
      'Pickup from your location, delivery to the destination.'),
  Service(Icons.verified_user_outlined, 'Safe & Secure Transport',
      'Careful handling from loading to unloading.'),
];

class Strength {
  const Strength(this.icon, this.title);
  final IconData icon;
  final String title;
}

const strengths = <Strength>[
  Strength(Icons.public, 'Pan India service'),
  Strength(Icons.location_on_outlined, 'GPS tracking'),
  Strength(Icons.groups_outlined, 'Experienced team'),
  Strength(Icons.currency_rupee, 'Competitive rates'),
  Strength(Icons.support_agent, '24x7 support'),
];

ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: Brand.navy).copyWith(
    primary: Brand.navy,
    secondary: Brand.orange,
    surface: Colors.white,
  );
  final base = ThemeData(useMaterial3: true, colorScheme: scheme);
  final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(8));
  const buttonPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 14);

  return base.copyWith(
    scaffoldBackgroundColor: Colors.white,
    textTheme: GoogleFonts.montserratTextTheme(base.textTheme)
        .apply(bodyColor: Brand.ink, displayColor: Brand.navy),
    appBarTheme: const AppBarTheme(
      backgroundColor: Brand.navy,
      foregroundColor: Colors.white,
      elevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: Brand.orangeSoft,
      labelTextStyle: const WidgetStatePropertyAll(
          TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(shape: shape, padding: buttonPadding),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(shape: shape, padding: buttonPadding),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Brand.navy, width: 2),
      ),
    ),
    dividerTheme: const DividerThemeData(color: Brand.line, space: 1),
  );
}
