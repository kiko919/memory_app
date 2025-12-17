import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../repository/card_repository.dart';

class AddCardPage extends StatefulWidget {
  const AddCardPage({super.key});

  @override
  State<AddCardPage> createState() => _AddCardPageState();
}

class _AddCardPageState extends State<AddCardPage> {
  final TextEditingController _questionController = TextEditingController();
  final TextEditingController _answerController = TextEditingController();

  void _saveCard({bool continueNext = false}) {
    if (_questionController.text.isEmpty || _answerController.text.isEmpty) {
      return;
    }

    final newCard = CardModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      questionText: _questionController.text,
      answerText: _answerController.text,
    );

    CardRepository.instance.addCard(newCard);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('カードを保存しました')));

    if (continueNext) {
      _questionController.clear();
      _answerController.clear();
    } else {
      Navigator.pop(context); // 保存後は前の画面（Homeや一覧）に戻る
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('カード作成')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              '問題',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _questionController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '問題を入力してください',
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '答え',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _answerController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: '答えを入力してください',
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _saveCard(continueNext: false),
                    child: const Text('保存'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _saveCard(continueNext: true),
                    child: const Text('続けて保存'),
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
