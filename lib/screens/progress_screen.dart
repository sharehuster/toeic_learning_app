import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder progress; replace with real data later
    final topicProgress = [
      ('Business & Office', 0.3),
      ('Travel & Transportation', 0.5),
      ('Finance & Banking', 0.1),
      ('Technology & IT', 0.2),
      ('Health & Lifestyle', 0.4),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: ListView.separated(
        itemCount: topicProgress.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, i) {
          final (name, value) = topicProgress[i];
          return ListTile(
            title: Text(name),
            subtitle: LinearProgressIndicator(value: value),
            trailing: Text('${(value * 100).round()}%'),
          );
        },
      ),
    );
  }
}
