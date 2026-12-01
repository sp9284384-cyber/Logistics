import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'brand.dart';
import 'widgets.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key, this.service});

  /// Service pre-selected from the Services tab.
  final String? service;

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _from = TextEditingController();
  final _to = TextEditingController();
  final _notes = TextEditingController();
  String? _service;

  @override
  void initState() {
    super.initState();
    _service = widget.service;
  }

  @override
  void didUpdateWidget(covariant ContactScreen old) {
    super.didUpdateWidget(old);
    if (widget.service != null && widget.service != old.service) {
      setState(() => _service = widget.service);
    }
  }

  @override
  void dispose() {
    for (final c in [_name, _phone, _from, _to, _notes]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? v, String message) =>
      (v == null || v.trim().isEmpty) ? message : null;

  void _send() {
    if (!_formKey.currentState!.validate()) return;
    final lines = [
      'Hello Ganraj Logistics Service, I would like a quote.',
      'Name: ${_name.text.trim()}',
      'Phone: ${_phone.text.trim()}',
      if (_service != null) 'Service: $_service',
      'Pickup: ${_from.text.trim()}',
      'Drop: ${_to.text.trim()}',
      if (_notes.text.trim().isNotEmpty) 'Details: ${_notes.text.trim()}',
    ];
    openUri(context, Brand.whatsappUri(lines.join('\n')));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final heading = text.titleLarge?.copyWith(fontWeight: FontWeight.w800);

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text('Owner', style: text.labelLarge),
        Text(Brand.owner,
            style: text.headlineSmall?.copyWith(
                color: Brand.orange, fontWeight: FontWeight.w800)),
        const SizedBox(height: 16),
        _ActionRow(
          icon: Icons.call,
          title: Brand.phone,
          subtitle: 'Call',
          onTap: () => openUri(context, Brand.callUri),
        ),
        _ActionRow(
          icon: Icons.chat_outlined,
          title: 'WhatsApp',
          subtitle: Brand.phone,
          onTap: () => openUri(context, Brand.whatsappUri()),
        ),
        _ActionRow(
          icon: Icons.mail_outline,
          title: Brand.email,
          subtitle: 'Email',
          onTap: () => openUri(context, Brand.mailUri),
        ),
        const SizedBox(height: 32),
        Text('Request a quote', style: heading),
        const SizedBox(height: 4),
        const Text('Your request opens in WhatsApp, ready to send.'),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Your name'),
                validator: (v) => _required(v, 'Enter your name'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                decoration:
                    const InputDecoration(labelText: 'Mobile number'),
                validator: (v) => (v == null || v.length != 10)
                    ? 'Enter a 10-digit mobile number'
                    : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _service,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Service'),
                items: [
                  for (final s in services)
                    DropdownMenuItem(value: s.title, child: Text(s.title)),
                ],
                onChanged: (v) => setState(() => _service = v),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _from,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Pickup city'),
                validator: (v) => _required(v, 'Enter the pickup city'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _to,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: 'Drop city'),
                validator: (v) => _required(v, 'Enter the drop city'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _notes,
                minLines: 2,
                maxLines: 4,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Load details (optional)',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style:
                      FilledButton.styleFrom(backgroundColor: Brand.orange),
                  onPressed: _send,
                  icon: const Icon(Icons.send),
                  label: const Text('Send on WhatsApp'),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text('Registered address', style: heading),
        const SizedBox(height: 8),
        Text(Brand.address, style: text.bodyLarge),
        const SizedBox(height: 4),
        TextButton.icon(
          style: TextButton.styleFrom(
              padding: EdgeInsets.zero, foregroundColor: Brand.navy),
          onPressed: () => openUri(context, Brand.mapsUri),
          icon: const Icon(Icons.location_on_outlined),
          label: const Text('Open in Maps',
              style: TextStyle(fontWeight: FontWeight.w800)),
        ),
        const SizedBox(height: 16),
        Text('GST No. ${Brand.gst} (Proprietorship)',
            style: text.bodyMedium),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: CircleAvatar(
            backgroundColor: Brand.navy,
            foregroundColor: Colors.white,
            child: Icon(icon),
          ),
          title: Text(title,
              style: const TextStyle(fontWeight: FontWeight.w800)),
          subtitle: Text(subtitle),
          onTap: onTap,
        ),
      ],
    );
  }
}
