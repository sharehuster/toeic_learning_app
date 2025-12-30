// TODO Implement this library.
import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/vocab.dart';
import '../widgets/flashcard.dart';

class FlashcardScreen extends StatefulWidget {
  final String? topicId;
  const FlashcardScreen({super.key, this.topicId});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  int index = 0;
  late List<Vocab> list;

  @override
  void initState() {
    super.initState();
    list = sampleVocab
        .where(
          (v) => widget.topicId == null ? true : v.topicId == widget.topicId,
        )
        .toList();
  }

  void next() {
    setState(() => index = (index + 1) % list.length);
  }

  void prev() {
    setState(() => index = (index - 1 + list.length) % list.length);
  }

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Flashcards'),
          // mặc định sẽ có nút back nếu màn này được push từ màn trước
        ),

        body: Center(child: Text('No vocab in this topic')),
      );
    }
    final v = list[index];
    return Scaffold(
      appBar: AppBar(title: const Text('Flashcards')),
      body: Column(
        children: [
          Flashcard(
            vocab: v,
            onPlayAudio: () {
              // TODO: integrate audio player
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Play audio')));
            },
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.tonal(
                onPressed: prev,
                child: const Text('Previous'),
              ),
              const SizedBox(width: 12),
              FilledButton(onPressed: next, child: const Text('Next')),
            ],
          ),
          const SizedBox(height: 16),
          Text('Card ${index + 1} of ${list.length}'),
        ],
      ),
    );
  }
}
