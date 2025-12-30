import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/flashcard_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/progress_screen.dart';

class AppRouter {
  static const home = '/';
  static const flashcards = '/flashcards';
  static const quiz = '/quiz';
  static const progress = '/progress';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case flashcards:
        return MaterialPageRoute(
          builder: (_) =>
              FlashcardScreen(topicId: settings.arguments as String?),
        );
      case quiz:
        return MaterialPageRoute(
          builder: (_) => QuizScreen(topicId: settings.arguments as String?),
        );
      case progress:
        return MaterialPageRoute(builder: (_) => const ProgressScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
