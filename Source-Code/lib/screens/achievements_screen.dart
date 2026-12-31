import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  static const List<_AchievementBadge> _badges = [
    _AchievementBadge(
      title: 'First Step',
      description: 'Complete your first quiz',
      icon: Icons.flag_rounded,
      color: AppTheme.primaryBlue,
      unlocked: true,
    ),
    _AchievementBadge(
      title: 'High Scorer',
      description: 'Score 80% or higher on a quiz',
      icon: Icons.trending_up_rounded,
      color: AppTheme.accentRed,
      unlocked: true,
    ),
    _AchievementBadge(
      title: 'Perfect Score',
      description: 'Answer every question correctly',
      icon: Icons.workspace_premium_rounded,
      color: Color(0xFFD4A017),
      unlocked: true,
    ),
    _AchievementBadge(
      title: 'CPR Ready',
      description: 'Complete the CPR quiz',
      icon: Icons.favorite_rounded,
      color: AppTheme.accentRed,
      unlocked: true,
    ),
    _AchievementBadge(
      title: 'Daily Challenger',
      description: 'Complete 3 daily quizzes',
      icon: Icons.calendar_today_rounded,
      color: AppTheme.primaryBlue,
      unlocked: false,
    ),
    _AchievementBadge(
      title: 'First Aid Master',
      description: 'Complete all 5 categories',
      icon: Icons.military_tech_rounded,
      color: Color(0xFFD4A017),
      unlocked: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final unlockedCount = _badges.where((b) => b.unlocked).length;
    final progress = unlockedCount / _badges.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Achievements',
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Badges Unlocked',
                        style: textTheme.titleMedium?.copyWith(
                          color: AppTheme.pureWhite,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.accentRed,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '$unlockedCount / ${_badges.length}',
                          style: const TextStyle(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor:
                          AppTheme.pureWhite.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppTheme.pureWhite,
                      ),
                    ),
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
                  'Your Badges',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _badges.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: ResponsiveHelper.gridColumns(context),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                mainAxisExtent: 174,
              ),
              itemBuilder: (context, index) {
                final badge = _badges[index];
                final displayColor =
                    badge.unlocked ? badge.color : colorScheme.outline;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: badge.unlocked
                          ? badge.color.withValues(alpha: 0.45)
                          : const Color(0xFFDCE4F2),
                      width: badge.unlocked ? 1.5 : 1,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                color: displayColor.withValues(alpha: 0.14),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                badge.icon,
                                size: 30,
                                color: displayColor,
                              ),
                            ),
                            if (!badge.unlocked)
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(
                                  color: colorScheme.surface,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.lock_rounded,
                                  size: 14,
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          badge.title,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: badge.unlocked
                                ? colorScheme.onSurface
                                : colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          badge.description,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AchievementBadge {
  const _AchievementBadge({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.unlocked,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final bool unlocked;
}
