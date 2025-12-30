import 'package:flutter/material.dart';
import '../models/vocab.dart';

class Flashcard extends StatelessWidget {
  final Vocab vocab;
  final VoidCallback? onPlayAudio;

  const Flashcard({super.key, required this.vocab, this.onPlayAudio});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(vocab.word, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(vocab.phonetic, style: Theme.of(context).textTheme.bodyMedium),
            const Divider(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Meaning (VI): ${vocab.meaningVi}'),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Example: ${vocab.example}'),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: 'Previous',
                  onPressed: null, // logic handled in screen
                  icon: const Icon(Icons.chevron_left),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Play audio',
                  onPressed: onPlayAudio,
                  icon: const Icon(Icons.volume_up),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Next',
                  onPressed: null, // logic handled in screen
                  icon: const Icon(Icons.chevron_right),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
