class CardModel {
  final String id;
  final String questionText;
  final String answerText;
  final List<String> tags;

  CardModel({
    required this.id,
    required this.questionText,
    required this.answerText,
    this.tags = const [],
  });
}
