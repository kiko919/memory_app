import '../models/card_model.dart';

class CardRepository {
  CardRepository._privateConstructor();
  static final CardRepository instance = CardRepository._privateConstructor();

  final List<CardModel> _cards = [
    // 仮データ
    CardModel(
      id: '1',
      questionText: 'SQLのSELECT文の基本構文は？',
      answerText: 'SELECT 列名 FROM テーブル名;',
      tags: ['SQL', '基本'],
    ),
    CardModel(
      id: '2',
      questionText: 'Flutterで画面遷移に使うクラスは？',
      answerText: 'Navigator',
      tags: ['Flutter'],
    ),
  ];

  List<CardModel> get cards => _cards;

  // すべてのカードを取得するゲッター
  List<CardModel> get allCards => _cards;

  void addCard(CardModel card) {
    _cards.add(card);
  }

  void clearAll() {
    _cards.clear();
  }
}
