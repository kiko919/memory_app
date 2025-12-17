import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Memory App'), centerTitle: true),

      // ＋（カード追加）
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: カード追加画面へ
        },
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 復習する
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: 復習画面へ
                },
                child: const Text('復習する', style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 20),

            // 検索
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton.icon(
                onPressed: () {
                  // TODO: 検索画面へ
                },
                icon: const Icon(Icons.search),
                label: const Text('検索', style: TextStyle(fontSize: 18)),
              ),
            ),

            const SizedBox(height: 20),

            // カード一覧
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton(
                onPressed: () {
                  // TODO: カード一覧画面へ
                },
                child: const Text('カード一覧', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
