import 'package:flutter/material.dart';
import '../repository/card_repository.dart';
import '../models/card_model.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  late List<CardModel> _cards;
  int _currentIndex = 0;
  bool _showAnswer = false;

  @override
  void initState() {
    super.initState();
    _cards = CardRepository.instance.allCards.toList();
  }

  void _toggleAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  void _nextCard() {
    setState(() {
      if (_currentIndex < _cards.length - 1) {
        _currentIndex++;
        _showAnswer = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_cards.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('復習')),
        body: const Center(child: Text('カードがありません')),
      );
    }

    final card = _cards[_currentIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('復習')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('問題', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 8),
            Text(card.questionText, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            if (_showAnswer)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '答え',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),
                  Text(card.answerText, style: const TextStyle(fontSize: 18)),
                ],
              ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _toggleAnswer,
                    child: Text(_showAnswer ? '隠す' : '答えを見る'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _nextCard,
                    child: const Text('次のカード'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
