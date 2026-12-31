import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';
import 'achievements_screen.dart';
import 'quiz_history_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  static const List<_CategoryProgress> _progressList = [
    _CategoryProgress(
      category: 'Basic First Aid',
      progress: 0.80,
      accentColor: AppTheme.primaryBlue,
    ),
    _CategoryProgress(
      category: 'CPR',
      progress: 0.65,
      accentColor: AppTheme.accentRed,
    ),
    _CategoryProgress(
      category: 'Burns',
      progress: 0.50,
      accentColor: AppTheme.accentRed,
    ),
    _CategoryProgress(
      category: 'Bleeding',
      progress: 0.75,
      accentColor: AppTheme.primaryBlue,
    ),
    _CategoryProgress(
      category: 'Fractures',
      progress: 0.40,
      accentColor: AppTheme.primaryBlue,
    ),
  ];

  static const List<_QuizScoreRecord> _recentScores = [
    _QuizScoreRecord(
      category: 'Basic First Aid',
      score: 4,
      total: 4,
      date: 'Today',
    ),
    _QuizScoreRecord(
      category: 'CPR',
      score: 3,
      total: 4,
      date: 'Yesterday',
    ),
    _QuizScoreRecord(
      category: 'Bleeding',
      score: 3,
      total: 4,
      date: '2 days ago',
    ),
  ];

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _displayName = 'Aidquiz Learner';
  String _username = 'aidquiz_learner';

  Future<void> _showEditProfileDialog() async {
    final nameController = TextEditingController(text: _displayName);
    final usernameController = TextEditingController(text: _username);
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Row(
          children: [
            Icon(Icons.edit_rounded, color: AppTheme.primaryBlue),
            SizedBox(width: 8),
            Text('Edit Profile'),
          ],
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  prefixText: '@',
                  prefixIcon: Icon(Icons.alternate_email_rounded),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a username';
                  }
                  if (value.trim().contains(' ')) {
                    return 'Username cannot contain spaces';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.of(dialogContext).pop(true);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      setState(() {
        _displayName = nameController.text.trim();
        _username = usernameController.text.trim();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated.')),
      );
    }

    nameController.dispose();
    usernameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Edit Profile',
            icon: const Icon(Icons.edit_rounded),
            onPressed: _showEditProfileDialog,
          ),
        ],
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
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppTheme.pureWhite,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppTheme.accentRed,
                        width: 2.5,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 38,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _displayName,
                          style: textTheme.titleLarge?.copyWith(
                            color: AppTheme.pureWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '@$_username',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppTheme.pureWhite.withValues(alpha: 0.85),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.accentRed,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'FIRST AID TRAINEE',
                            style: TextStyle(
                              color: AppTheme.pureWhite,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Row(
              children: [
                Expanded(
                  child: _SummaryTile(
                    label: 'Quizzes',
                    value: '3',
                    color: AppTheme.primaryBlue,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _SummaryTile(
                    label: 'Avg Score',
                    value: '83%',
                    color: AppTheme.accentRed,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _SummaryTile(
                    label: 'Best',
                    value: '100%',
                    color: AppTheme.primaryBlue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFFFEBEE),
                  child: Icon(
                    Icons.workspace_premium_rounded,
                    color: AppTheme.accentRed,
                  ),
                ),
                title: const Text(
                  'Achievements',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('4 of 6 badges unlocked'),
                trailing: const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.primaryBlue,
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AchievementsScreen(),
                    ),
                  );
                },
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
                  'Learning Progress',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: ProfileScreen._progressList.map((item) {
                    final percent = (item.progress * 100).round();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                item.category,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '$percent%',
                                style: textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: item.accentColor,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: item.progress,
                              minHeight: 8,
                              backgroundColor:
                                  item.accentColor.withValues(alpha: 0.14),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                item.accentColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  width: 4,
                  height: 22,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Recent Quiz Scores',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const QuizHistoryScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'View All',
                    style: TextStyle(
                      color: AppTheme.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...ProfileScreen._recentScores.map((record) {
              final percent = ((record.score / record.total) * 100).round();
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
                        Icons.quiz_rounded,
                        color: badgeColor,
                      ),
                    ),
                    title: Text(
                      record.category,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(record.date),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${record.score}/${record.total}',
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

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryProgress {
  const _CategoryProgress({
    required this.category,
    required this.progress,
    required this.accentColor,
  });

  final String category;
  final double progress;
  final Color accentColor;
}

class _QuizScoreRecord {
  const _QuizScoreRecord({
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
