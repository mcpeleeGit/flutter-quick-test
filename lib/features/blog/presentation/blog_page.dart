import 'package:flutter/material.dart';

class BlogPage extends StatelessWidget {
  const BlogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('나의 블로그'),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month)),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 8,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) => Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Chip(
                      label: Text('Mood ${index % 3 + 1}'),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    const Spacer(),
                    Text('2026.02.${index + 1}'),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '블로그 제목 ${index + 1}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text('오늘 느낀 생각을 짧게 정리합니다. 라이프 매니저 활용 노하우와 루틴을 남겨요.'),
                const SizedBox(height: 12),
                Row(
                  children: const [
                    Icon(Icons.lock_outline, size: 16),
                    SizedBox(width: 6),
                    Text('비공개 · 캘린더 제목 공유'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.edit),
        label: const Text('새 글 작성'),
      ),
    );
  }
}
