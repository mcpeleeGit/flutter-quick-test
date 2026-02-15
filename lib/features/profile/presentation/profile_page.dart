import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('마이 페이지')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const CircleAvatar(radius: 32, child: Icon(Icons.person)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('플랜 님', style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          '"계획으로 만드는 라이프 디자인"',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit_outlined),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _StatCard(theme: theme),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                _SettingTile(
                  title: '알림 설정',
                  subtitle: '푸시 & 이메일 알림 관리',
                  icon: Icons.notifications_outlined,
                ),
                _SettingTile(
                  title: '테마',
                  subtitle: '시스템 · 라이트 · 다크',
                  icon: Icons.dark_mode_outlined,
                ),
                _SettingTile(
                  title: '데이터 백업',
                  subtitle: '내보내기 · 가져오기',
                  icon: Icons.cloud_sync_outlined,
                ),
                _SettingTile(
                  title: '계정 관리',
                  subtitle: '비밀번호 변경, 로그아웃, 계정 삭제',
                  icon: Icons.lock_outline,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('이번 달 활동', style: theme.textTheme.titleMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                _StatItem(label: '완료율', value: '78%'),
                _StatItem(label: '게시판', value: '12건'),
                _StatItem(label: '블로그', value: '6건'),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.auto_graph),
              label: const Text('상세 통계 보기'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: Theme.of(context).textTheme.headlineSmall),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}
