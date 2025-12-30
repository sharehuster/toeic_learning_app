import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../widgets/topic_card.dart';
import '../app_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TOEIC Vocabulary 3000')),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.style), label: 'Flashcards'),
          NavigationDestination(icon: Icon(Icons.quiz), label: 'Quiz'),
          NavigationDestination(icon: Icon(Icons.insights), label: 'Progress'),
        ],
        onDestinationSelected: (i) {
          switch (i) {
            case 1:
              Navigator.pushNamed(context, AppRouter.flashcards);
              break;
            case 2:
              Navigator.pushNamed(context, AppRouter.quiz);
              break;
            case 3:
              Navigator.pushNamed(context, AppRouter.progress);
              break;
            default:
              break;
          }
        },
      ),
      body: ListView.builder(
        itemCount: topics.length,
        itemBuilder: (context, index) {
          final t = topics[index];
          return TopicCard(
            topic: t,
            onOpenFlashcards: () => Navigator.pushNamed(
              context,
              AppRouter.flashcards,
              arguments: t.id,
            ),
            onOpenQuiz: () =>
                Navigator.pushNamed(context, AppRouter.quiz, arguments: t.id),
          );
        },
      ),
    );
  }
}
