import 'package:flutter/material.dart';

class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      'Login berhasil',
      'Data dashboard diperbarui',
      'Profil dilihat',
      'Booking ruangan dibuat',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Aktivitas')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) => ListTile(
          leading: const Icon(Icons.history),
          title: Text(items[i]),
        ),
      ),
    );
  }
}