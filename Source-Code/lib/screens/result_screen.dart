import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/quiz_share_sheet.dart';
import '../widgets/responsive_layout.dart';
import 'quiz_question_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.categoryTitle,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.incorrectAnswers,
    required this.skippedAnswers,
    this.timeLimitMinutes = 5,
  });

  final String categoryTitle;
  final int totalQuestions;
  final int correctAnswers;
  final int incorrectAnswers;
  final int skippedAnswers;
  final int timeLimitMinutes;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final percentage =
        totalQuestions == 0 ? 0 : ((correctAnswers / totalQuestions) * 100).round();
    final passed = percentage >= 50;
    final statusColor = passed ? AppTheme.primaryBlue : AppTheme.accentRed;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quiz Results',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            tooltip: 'Share Result',
            icon: const Icon(Icons.share_rounded),
            onPressed: () {
              QuizShareSheet.show(
                context,
                title: 'Share Quiz Result',
                shareMessage:
                    'I scored $correctAnswers/$totalQuestions ($percentage%) on the $categoryTitle quiz in Aidquiz! Try to beat my score!',
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: ResponsiveHelper.horizontalPadding(context),
                vertical: 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight - 40,
                ),
                child: IntrinsicHeight(
                  child: ResponsiveCenter(
                    maxWidth: 560,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Spacer(),
                        Center(
                          child: SizedBox(
                            width: 156,
                            height: 156,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                CircularProgressIndicator(
                                  value: totalQuestions == 0
                                      ? 0
                                      : correctAnswers / totalQuestions,
                                  strokeWidth: 12,
                                  backgroundColor:
                                      statusColor.withValues(alpha: 0.14),
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    statusColor,
                                  ),
                                ),
                                Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '$percentage%',
                                        style:
                                            textTheme.displaySmall?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: statusColor,
                                        ),
                                      ),
                                      Text(
                                        '$correctAnswers / $totalQuestions',
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          passed ? 'Great Job!' : 'Keep Practicing!',
                          style: textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'You completed the $categoryTitle quiz.',
                          style: textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 28),
                        Row(
                          children: [
                            Expanded(
                              child: _StatCard(
                                label: 'Correct',
                                value: '$correctAnswers',
                                icon: Icons.check_circle_rounded,
                                color: Colors.green.shade700,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _StatCard(
                                label: 'Incorrect',
                                value: '$incorrectAnswers',
                                icon: Icons.cancel_rounded,
                                color: AppTheme.accentRed,
                              ),
                            ),
                            if (skippedAnswers > 0) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                child: _StatCard(
                                  label: 'Skipped',
                                  value: '$skippedAnswers',
                                  icon: Icons.remove_circle_rounded,
                                  color: AppTheme.primaryBlue,
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 24),
                        const Spacer(),
                        FilledButton.icon(
                          onPressed: () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute<void>(
                                builder: (_) => QuizQuestionScreen(
                                  categoryTitle: categoryTitle,
                                  timeLimitMinutes: timeLimitMinutes,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.replay_rounded),
                          label: const Text(
                            'Retry Quiz',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  QuizShareSheet.show(
                                    context,
                                    title: 'Share Quiz Result',
                                    shareMessage:
                                        'I scored $correctAnswers/$totalQuestions ($percentage%) on the $categoryTitle quiz in Aidquiz! Try to beat my score!',
                                  );
                                },
                                icon: const Icon(Icons.share_rounded),
                                label: const Text(
                                  'Share',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.accentRed,
                                  side: const BorderSide(
                                    color: AppTheme.accentRed,
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.of(context)
                                      .popUntil((route) => route.isFirst);
                                },
                                icon: const Icon(Icons.home_rounded),
                                label: const Text(
                                  'Home',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.primaryBlue,
                                  side: const BorderSide(
                                    color: AppTheme.primaryBlue,
                                  ),
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Column(
          children: [
            Icon(icon, color: color, size: 26),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
