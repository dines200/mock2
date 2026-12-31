import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';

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
        child: ResponsiveCenter(
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.horizontalPadding(context),
              vertical: 20,
            ),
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
              final medal = _MedalStyle.forRank(entry.rank);
              final accentColor = entry.isCurrentUser
                  ? AppTheme.accentRed
                  : (medal?.primaryColor ?? AppTheme.primaryBlue);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: entry.isCurrentUser
                          ? AppTheme.accentRed
                          : (medal?.borderColor ?? const Color(0xFFDCE4F2)),
                      width: (entry.isCurrentUser || medal != null) ? 2 : 1,
                    ),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: medal != null
                          ? medal.primaryColor.withValues(alpha: 0.2)
                          : accentColor.withValues(alpha: 0.12),
                      child: medal != null
                          ? Icon(
                              Icons.workspace_premium_rounded,
                              color: medal.primaryColor,
                              size: 24,
                            )
                          : Text(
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
                        if (medal != null) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: medal.primaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              medal.label,
                              style: TextStyle(
                                color: medal.textColor,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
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
    final medal = _MedalStyle.forRank(entry.rank)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            Container(
              padding: const EdgeInsets.all(2.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: medal.primaryColor,
                boxShadow: [
                  BoxShadow(
                    color: medal.primaryColor.withValues(alpha: 0.45),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CircleAvatar(
                radius: isFirst ? 26 : 21,
                backgroundColor: AppTheme.pureWhite,
                child: Icon(
                  Icons.workspace_premium_rounded,
                  color: medal.primaryColor,
                  size: isFirst ? 30 : 24,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: medal.primaryColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppTheme.pureWhite, width: 1.5),
              ),
              child: Text(
                '${entry.rank}',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: medal.textColor,
                ),
              ),
            ),
          ],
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
        const SizedBox(height: 2),
        Text(
          medal.label,
          style: TextStyle(
            color: medal.primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 10,
            letterSpacing: 0.6,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 72,
          height: height,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: medal.primaryColor.withValues(alpha: 0.24),
            border: Border(
              top: BorderSide(color: medal.primaryColor, width: 3),
            ),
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

class _MedalStyle {
  const _MedalStyle({
    required this.label,
    required this.primaryColor,
    required this.borderColor,
    required this.textColor,
  });

  final String label;
  final Color primaryColor;
  final Color borderColor;
  final Color textColor;

  static _MedalStyle? forRank(int rank) {
    switch (rank) {
      case 1:
        return const _MedalStyle(
          label: 'GOLD',
          primaryColor: Color(0xFFD4A017),
          borderColor: Color(0xFFF5C842),
          textColor: AppTheme.pureWhite,
        );
      case 2:
        return const _MedalStyle(
          label: 'SILVER',
          primaryColor: Color(0xFF8A9BA8),
          borderColor: Color(0xFFB8C4CC),
          textColor: AppTheme.pureWhite,
        );
      case 3:
        return const _MedalStyle(
          label: 'BRONZE',
          primaryColor: Color(0xFFB87333),
          borderColor: Color(0xFFD29357),
          textColor: AppTheme.pureWhite,
        );
      default:
        return null;
    }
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
