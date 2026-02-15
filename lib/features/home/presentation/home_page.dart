import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar.large(
          title: const Text('오늘의 브리핑'),
          actions: [
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_outlined),
            ),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          sliver: SliverList.list(
            children: const [
              _SummaryCard(),
              _TodayTodoCard(),
              _CalendarPreviewCard(),
              _CommunityHighlightsCard(),
              _InsightCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '안녕하세요, 플랜입니다 👋',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '오늘 완료율 62% · 스트릭 4일째',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const CircleAvatar(
              radius: 28,
              backgroundColor: Color(0x1A5562F4),
              child: Icon(Icons.sunny, color: Color(0xFF5562F4)),
            ),
          ],
        ),
      ),
    );
  }
}

class _TodayTodoCard extends StatelessWidget {
  const _TodayTodoCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('오늘의 할 일', style: theme.textTheme.titleMedium),
                TextButton(onPressed: () {}, child: const Text('전체 보기')),
              ],
            ),
            const SizedBox(height: 12),
            ...List.generate(3, (index) => _TodoRow(index: index)),
          ],
        ),
      ),
    );
  }
}

class _TodoRow extends StatelessWidget {
  const _TodoRow({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: scheme.outlineVariant),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '할 일 ${index + 1}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  '오후 2:00 · 우선순위 보통',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.drag_indicator, color: Colors.grey),
        ],
      ),
    );
  }
}

class _CalendarPreviewCard extends StatelessWidget {
  const _CalendarPreviewCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('캘린더', style: Theme.of(context).textTheme.titleMedium),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.calendar_month),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _CalendarChip(label: '오늘 미팅', color: Color(0xFF5562F4)),
                _CalendarChip(label: '만다라 리뷰', color: Color(0xFF3BA8A8)),
                _CalendarChip(label: '러닝 5km', color: Color(0xFFE07A5F)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CalendarChip extends StatelessWidget {
  const _CalendarChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      avatar: CircleAvatar(backgroundColor: color, radius: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

class _CommunityHighlightsCard extends StatelessWidget {
  const _CommunityHighlightsCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('커뮤니티 소식', style: Theme.of(context).textTheme.titleMedium),
                TextButton(onPressed: () {}, child: const Text('게시판')),
              ],
            ),
            const SizedBox(height: 12),
            ...List.generate(3, (index) => _FeedRow(index: index)),
          ],
        ),
      ),
    );
  }
}

class _FeedRow extends StatelessWidget {
  const _FeedRow({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '회원 게시판 글 제목 ${index + 1}',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Row(
            children: [
              CircleAvatar(
                radius: 10,
                backgroundColor: scheme.surfaceContainerHigh,
                child: const Icon(Icons.person, size: 12),
              ),
              const SizedBox(width: 8),
              Text(
                '작성자 · 1시간 전',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '이번 주 인사이트',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '평일 대비 주말 완료율이 25% 낮아요. 루틴 시간을 앞당겨볼까요?',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.auto_graph),
              label: const Text('통계 보기'),
            ),
          ],
        ),
      ),
    );
  }
}
