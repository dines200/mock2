import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';

class QuizHistoryScreen extends StatelessWidget {
  const QuizHistoryScreen({super.key});

  static const List<_HistoryEntry> _entries = [
    _HistoryEntry(
      category: 'Basic First Aid',
      score: 4,
      total: 4,
      date: 'Dec 31, 2026',
    ),
    _HistoryEntry(
      category: 'CPR',
      score: 3,
      total: 4,
      date: 'Dec 30, 2026',
    ),
    _HistoryEntry(
      category: 'Bleeding',
      score: 3,
      total: 4,
      date: 'Dec 29, 2026',
    ),
    _HistoryEntry(
      category: 'Burns',
      score: 2,
      total: 4,
      date: 'Dec 28, 2026',
    ),
    _HistoryEntry(
      category: 'Fractures',
      score: 2,
      total: 4,
      date: 'Dec 27, 2026',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final sortedEntries = List<_HistoryEntry>.from(_entries)
      ..sort((a, b) => b.score.compareTo(a.score));

    final totalScore =
        sortedEntries.fold<int>(0, (sum, entry) => sum + entry.score);
    final totalPossible =
        sortedEntries.fold<int>(0, (sum, entry) => sum + entry.total);
    final overallPercent = totalPossible == 0
        ? 0
        : ((totalScore / totalPossible) * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz History',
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
              padding: const EdgeInsets.all(20),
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _HeaderStat(
                    label: 'Attempts',
                    value: '${sortedEntries.length}',
                  ),
                  _HeaderStat(
                    label: 'Total Score',
                    value: '$totalScore/$totalPossible',
                  ),
                  _HeaderStat(
                    label: 'Accuracy',
                    value: '$overallPercent%',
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
                  'Sorted by Highest Score',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...sortedEntries.map((entry) {
              final percent =
                  entry.total == 0 ? 0 : ((entry.score / entry.total) * 100).round();
              final passed = percent >= 50;
              final badgeColor =
                  passed ? AppTheme.primaryBlue : AppTheme.accentRed;

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: badgeColor.withValues(alpha: 0.12),
                      child: Icon(
                        passed
                            ? Icons.check_circle_outline_rounded
                            : Icons.error_outline_rounded,
                        color: badgeColor,
                      ),
                    ),
                    title: Text(
                      entry.category,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(entry.date),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${entry.score} / ${entry.total}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: badgeColor,
                          ),
                        ),
                        Text(
                          '$percent%',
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

class _HeaderStat extends StatelessWidget {
  const _HeaderStat({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: AppTheme.pureWhite,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            color: AppTheme.pureWhite.withValues(alpha: 0.85),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _HistoryEntry {
  const _HistoryEntry({
    required this.category,
    required this.score,
    required this.total,
    required this.date,
  });

  final String category;
  final int score;
  final int total;
  final String date;
}
