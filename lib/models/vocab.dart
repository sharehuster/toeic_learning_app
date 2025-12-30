class Vocab {
  final String id;
  final String word;
  final String phonetic;
  final String meaningVi;
  final String example;
  final String? audioUrl;
  final String topicId;

  const Vocab({
    required this.id,
    required this.word,
    required this.phonetic,
    required this.meaningVi,
    required this.example,
    this.audioUrl,
    required this.topicId,
  });
}
