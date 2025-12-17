import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../repository/card_repository.dart';

class CardListPage extends StatefulWidget {
  const CardListPage({super.key});

  @override
  State<CardListPage> createState() => _CardListPageState();
}

class _CardListPageState extends State<CardListPage> {
  final Set<String> _showAnswerIds = {};

  void _toggle(String id) {
    setState(() {
      if (_showAnswerIds.contains(id)) {
        _showAnswerIds.remove(id);
      } else {
        _showAnswerIds.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final cards = CardRepository.instance.allCards;

    return Scaffold(
      appBar: AppBar(title: const Text('カード一覧')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: cards.length,
        itemBuilder: (context, index) {
          final card = cards[index];
          final isAnswer = _showAnswerIds.contains(card.id);

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: InkWell(
              onTap: () => _toggle(card.id),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isAnswer ? '答え' : '問題',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isAnswer ? card.answerText : card.questionText,
                      style: const TextStyle(fontSize: 16),
                    ),
                    if (card.tags.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        children: card.tags
                            .map(
                              (tag) => Chip(
                                label: Text(tag),
                                visualDensity: VisualDensity.compact,
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
