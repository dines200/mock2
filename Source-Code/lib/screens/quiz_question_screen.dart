import 'dart:async';

import 'package:flutter/material.dart';

import '../models/quiz_question.dart';
import '../theme/app_theme.dart';

class QuizQuestionScreen extends StatefulWidget {
  const QuizQuestionScreen({
    super.key,
    required this.categoryTitle,
    this.timeLimitMinutes = 5,
  });

  final String categoryTitle;
  final int timeLimitMinutes;

  @override
  State<QuizQuestionScreen> createState() => _QuizQuestionScreenState();
}

class _QuizQuestionScreenState extends State<QuizQuestionScreen> {
  late final List<QuizQuestion> _questions;
  late List<int?> _selectedAnswers;
  int _currentIndex = 0;
  late int _remainingSeconds;
  Timer? _timer;
  bool _isFinished = false;

  static const List<String> _optionLabels = ['A', 'B', 'C', 'D'];

  int get _correctCount {
    var total = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_selectedAnswers[i] == _questions[i].correctIndex) {
        total++;
      }
    }
    return total;
  }

  int get _incorrectCount {
    var total = 0;
    for (var i = 0; i < _questions.length; i++) {
      final answer = _selectedAnswers[i];
      if (answer != null && answer != _questions[i].correctIndex) {
        total++;
      }
    }
    return total;
  }

  int get _unansweredCount {
    return _selectedAnswers.where((answer) => answer == null).length;
  }

  int get _score => _correctCount;

  @override
  void initState() {
    super.initState();
    _questions = QuizData.forCategory(widget.categoryTitle);
    _selectedAnswers = List<int?>.filled(_questions.length, null);
    _remainingSeconds = widget.timeLimitMinutes * 60;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _isFinished) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        timer.cancel();
        setState(() {
          _remainingSeconds = 0;
          _isFinished = true;
        });
        _showResultDialog();
      } else {
        setState(() {
          _remainingSeconds--;
        });
      }
    });
  }

  String _formatTime(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _handlePrevious() {
    if (_currentIndex == 0) return;
    setState(() {
      _currentIndex--;
    });
  }

  void _handleNext() {
    if (_selectedAnswers[_currentIndex] == null) return;

    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
      });
    } else {
      _timer?.cancel();
      setState(() {
        _isFinished = true;
      });
      _showResultDialog();
    }
  }

  void _restartQuiz() {
    _timer?.cancel();
    setState(() {
      _currentIndex = 0;
      _selectedAnswers = List<int?>.filled(_questions.length, null);
      _remainingSeconds = widget.timeLimitMinutes * 60;
      _isFinished = false;
    });
    _startTimer();
  }

  void _showResultDialog() {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final total = _questions.length;
        final correct = _correctCount;
        final incorrect = _incorrectCount;
        final unanswered = _unansweredCount;
        final percentage = total == 0 ? 0 : ((correct / total) * 100).round();
        final passed = correct >= (total / 2).ceil();
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Icon(
                passed ? Icons.emoji_events_rounded : Icons.refresh_rounded,
                color: passed ? AppTheme.primaryBlue : AppTheme.accentRed,
              ),
              const SizedBox(width: 8),
              Text(passed ? 'Great Job!' : 'Keep Practicing'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Total Score: $correct / $total ($percentage%)',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                widget.categoryTitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ScoreBadge(
                    label: 'Correct',
                    value: '$correct',
                    color: Colors.green.shade700,
                  ),
                  _ScoreBadge(
                    label: 'Incorrect',
                    value: '$incorrect',
                    color: AppTheme.accentRed,
                  ),
                  if (unanswered > 0)
                    _ScoreBadge(
                      label: 'Skipped',
                      value: '$unanswered',
                      color: AppTheme.primaryBlue,
                    ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _restartQuiz();
              },
              child: const Text('Retry'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Back to Home'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isLast = _currentIndex == _questions.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.categoryTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: _remainingSeconds <= 30
                  ? AppTheme.accentRed
                  : AppTheme.pureWhite.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.timer_outlined, size: 16),
                const SizedBox(width: 4),
                Text(
                  _formatTime(_remainingSeconds),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentIndex + 1} of ${_questions.length}',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryBlue,
                    ),
                  ),
                  Text(
                    '${(progress * 100).round()}%',
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.accentRed,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor:
                      AppTheme.primaryBlue.withValues(alpha: 0.12),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    AppTheme.accentRed,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    question.question,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: question.options.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final selectedIndex = _selectedAnswers[_currentIndex];
                    final hasAnswered = selectedIndex != null;
                    final isSelected = selectedIndex == index;
                    final isCorrect = index == question.correctIndex;

                    Color borderColor = colorScheme.outline;
                    Color bgColor = colorScheme.surface;
                    Color badgeColor = colorScheme.surfaceContainerHighest;
                    Color badgeTextColor = AppTheme.primaryBlue;
                    IconData trailingIcon = Icons.radio_button_off_rounded;
                    Color trailingColor = colorScheme.outline;

                    if (hasAnswered) {
                      if (isCorrect) {
                        borderColor = Colors.green.shade600;
                        bgColor = Colors.green.withValues(alpha: 0.1);
                        badgeColor = Colors.green.shade600;
                        badgeTextColor = AppTheme.pureWhite;
                        trailingIcon = Icons.check_circle_rounded;
                        trailingColor = Colors.green.shade600;
                      } else if (isSelected) {
                        borderColor = AppTheme.accentRed;
                        bgColor = AppTheme.accentRed.withValues(alpha: 0.1);
                        badgeColor = AppTheme.accentRed;
                        badgeTextColor = AppTheme.pureWhite;
                        trailingIcon = Icons.cancel_rounded;
                        trailingColor = AppTheme.accentRed;
                      }
                    } else if (isSelected) {
                      borderColor = AppTheme.primaryBlue;
                      bgColor = AppTheme.primaryBlue.withValues(alpha: 0.1);
                      badgeColor = AppTheme.primaryBlue;
                      badgeTextColor = AppTheme.pureWhite;
                      trailingIcon = Icons.radio_button_checked_rounded;
                      trailingColor = AppTheme.primaryBlue;
                    }

                    return InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: hasAnswered
                          ? null
                          : () {
                              setState(() {
                                _selectedAnswers[_currentIndex] = index;
                              });
                            },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: borderColor,
                            width: (isSelected || (hasAnswered && isCorrect))
                                ? 2
                                : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: badgeColor,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                _optionLabels[index],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: badgeTextColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                question.options[index],
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight:
                                      (isSelected || (hasAnswered && isCorrect))
                                          ? FontWeight.w600
                                          : FontWeight.normal,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              trailingIcon,
                              color: trailingColor,
                              size: 22,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (_selectedAnswers[_currentIndex] != null) ...[
                const SizedBox(height: 10),
                Builder(
                  builder: (context) {
                    final isAnswerCorrect =
                        _selectedAnswers[_currentIndex] ==
                            question.correctIndex;
                    final feedbackColor = isAnswerCorrect
                        ? Colors.green.shade700
                        : AppTheme.accentRed;
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: feedbackColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: feedbackColor.withValues(alpha: 0.4),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isAnswerCorrect
                                ? Icons.check_circle_rounded
                                : Icons.error_rounded,
                            color: feedbackColor,
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  isAnswerCorrect ? 'Correct!' : 'Incorrect',
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: feedbackColor,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  question.explanation,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurface,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _currentIndex == 0 ? null : _handlePrevious,
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text(
                        'Previous',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryBlue,
                        side: const BorderSide(color: AppTheme.primaryBlue),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      onPressed: _selectedAnswers[_currentIndex] == null
                          ? null
                          : _handleNext,
                      child: Text(
                        isLast ? 'Submit Quiz' : 'Next Question',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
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
    );
  }
}

class _ScoreBadge extends StatelessWidget {
  const _ScoreBadge({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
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
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
