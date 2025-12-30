import 'package:flutter/material.dart';

class QuizOption extends StatelessWidget {
  final String label;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const QuizOption({
    super.key,
    required this.label,
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(child: Text(label)),
      title: Text(text),
      selected: selected,
      onTap: onTap,
    );
  }
}
