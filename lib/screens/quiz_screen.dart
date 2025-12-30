import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/vocab.dart';
import '../widgets/quiz_option.dart';

class QuizScreen extends StatefulWidget {
  final String? topicId;
  const QuizScreen({super.key, this.topicId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late List<Vocab> list;
  int qIndex = 0;
  int? selected;
  int score = 0;

  @override
  void initState() {
    super.initState();
    list = sampleVocab
        .where(
          (v) => widget.topicId == null ? true : v.topicId == widget.topicId,
        )
        .toList();
  }

  void select(int i) {
    setState(() => selected = i);
  }

  void submit() {
    if (selected == null) return;
    // naive check: correct is option 0 meaning
    final correct = 0;
    final isCorrect = selected == correct;
    setState(() {
      if (isCorrect) score++;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(isCorrect ? 'Correct!' : 'Incorrect')),
    );
    next();
  }

  void next() {
    setState(() {
      qIndex = (qIndex + 1) % list.length;
      selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (list.isEmpty) {
      return const Scaffold(body: Center(child: Text('No vocab to quiz')));
    }
    final v = list[qIndex];
    final options = <String>[
      v.meaningVi,
      'phương án nhiễu 1',
      'phương án nhiễu 2',
      'phương án nhiễu 3',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Select the correct meaning:',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      v.word,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(v.phonetic),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, i) {
                  return QuizOption(
                    label: String.fromCharCode(65 + i),
                    text: options[i],
                    selected: selected == i,
                    onTap: () => select(i),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Score: $score'),
                FilledButton(onPressed: submit, child: const Text('Submit')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
