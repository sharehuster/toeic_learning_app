import 'package:flutter/material.dart';
import '../models/topic.dart';

class TopicCard extends StatelessWidget {
  final Topic topic;
  final VoidCallback onOpenFlashcards;
  final VoidCallback onOpenQuiz;

  const TopicCard({
    super.key,
    required this.topic,
    required this.onOpenFlashcards,
    required this.onOpenQuiz,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    topic.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${topic.wordCount} words',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            FilledButton.tonal(
              onPressed: onOpenFlashcards,
              child: const Text('Flashcards'),
            ),
            const SizedBox(width: 8),
            FilledButton(onPressed: onOpenQuiz, child: const Text('Quiz')),
          ],
        ),
      ),
    );
  }
}
