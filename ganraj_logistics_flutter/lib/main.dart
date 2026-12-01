import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'brand.dart';
import 'contact_screen.dart';
import 'home_screen.dart';
import 'services_screen.dart';
import 'widgets.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
  runApp(const GanrajApp());
}

class GanrajApp extends StatelessWidget {
  const GanrajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: Brand.name,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const Shell(),
    );
  }
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  static const _titles = ['Home', 'Services', 'Contact'];
  int _index = 0;
  String? _service;

  void _go(int index, {String? service}) {
    setState(() {
      _index = index;
      if (service != null) _service = service;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _index == 0
          ? null
          : AppBar(
              title: Text(_titles[_index],
                  style: const TextStyle(fontWeight: FontWeight.w800)),
              actions: [
                IconButton(
                  tooltip: 'Call ${Brand.phone}',
                  icon: const Icon(Icons.call),
                  onPressed: () => openUri(context, Brand.callUri),
                ),
              ],
            ),
      body: IndexedStack(
        index: _index,
        children: [
          HomeScreen(onContact: () => _go(2)),
          ServicesScreen(onQuote: (s) => _go(2, service: s)),
          ContactScreen(service: _service),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _go,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.local_shipping_outlined),
              selectedIcon: Icon(Icons.local_shipping),
              label: 'Services'),
          NavigationDestination(
              icon: Icon(Icons.phone_outlined),
              selectedIcon: Icon(Icons.phone),
              label: 'Contact'),
        ],
      ),
    );
  }
}
