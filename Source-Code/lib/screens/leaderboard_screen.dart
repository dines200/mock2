import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  static const List<_LeaderboardEntry> _entries = [
    _LeaderboardEntry(
      rank: 1,
      name: 'Aarav Patel',
      category: 'Basic First Aid',
      score: 400,
      percentage: 100,
    ),
    _LeaderboardEntry(
      rank: 2,
      name: 'Maya Lin',
      category: 'CPR',
      score: 380,
      percentage: 95,
    ),
    _LeaderboardEntry(
      rank: 3,
      name: 'Liam Carter',
      category: 'Bleeding',
      score: 360,
      percentage: 90,
    ),
    _LeaderboardEntry(
      rank: 4,
      name: 'Sophia Nair',
      category: 'Burns',
      score: 340,
      percentage: 85,
    ),
    _LeaderboardEntry(
      rank: 5,
      name: 'Aidquiz Learner',
      category: 'Basic First Aid',
      score: 332,
      percentage: 83,
      isCurrentUser: true,
    ),
    _LeaderboardEntry(
      rank: 6,
      name: 'Noah Kim',
      category: 'Fractures',
      score: 310,
      percentage: 78,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final topThree = _entries.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Leaderboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppTheme.primaryBlue,
                    AppTheme.secondaryBlue,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    'Top Learners',
                    style: textTheme.titleLarge?.copyWith(
                      color: AppTheme.pureWhite,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _PodiumItem(entry: topThree[1], height: 76),
                      _PodiumItem(entry: topThree[0], height: 98),
                      _PodiumItem(entry: topThree[2], height: 64),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  width: 4,
                  height: 22,
                  decoration: BoxDecoration(
                    color: AppTheme.accentRed,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'All Rankings',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ..._entries.map((entry) {
              final accentColor = entry.isCurrentUser
                  ? AppTheme.accentRed
                  : AppTheme.primaryBlue;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: entry.isCurrentUser
                          ? AppTheme.accentRed
                          : const Color(0xFFDCE4F2),
                      width: entry.isCurrentUser ? 2 : 1,
                    ),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: accentColor.withValues(alpha: 0.12),
                      child: Text(
                        '#${entry.rank}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: accentColor,
                        ),
                      ),
                    ),
                    title: Row(
                      children: [
                        Flexible(
                          child: Text(
                            entry.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (entry.isCurrentUser) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.accentRed,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'YOU',
                              style: TextStyle(
                                color: AppTheme.pureWhite,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    subtitle: Text(entry.category),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${entry.score} pts',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: accentColor,
                          ),
                        ),
                        Text(
                          '${entry.percentage}%',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _PodiumItem extends StatelessWidget {
  const _PodiumItem({
    required this.entry,
    required this.height,
  });

  final _LeaderboardEntry entry;
  final double height;

  @override
  Widget build(BuildContext context) {
    final isFirst = entry.rank == 1;
    final badgeColor = isFirst ? AppTheme.accentRed : AppTheme.pureWhite;
    final badgeTextColor = isFirst ? AppTheme.pureWhite : AppTheme.primaryBlue;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: isFirst ? 24 : 20,
          backgroundColor: badgeColor,
          child: Text(
            '#${entry.rank}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: badgeTextColor,
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 82,
          child: Text(
            entry.name.split(' ').first,
            style: const TextStyle(
              color: AppTheme.pureWhite,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 72,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppTheme.pureWhite.withValues(alpha: isFirst ? 0.25 : 0.16),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          ),
          child: Text(
            '${entry.score}',
            style: const TextStyle(
              color: AppTheme.pureWhite,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}

class _LeaderboardEntry {
  const _LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.category,
    required this.score,
    required this.percentage,
    this.isCurrentUser = false,
  });

  final int rank;
  final String name;
  final String category;
  final int score;
  final int percentage;
  final bool isCurrentUser;
}
