import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

class QuizShareSheet extends StatelessWidget {
  const QuizShareSheet({
    super.key,
    required this.title,
    required this.shareMessage,
  });

  final String title;
  final String shareMessage;

  static Future<void> show(
    BuildContext context, {
    required String title,
    required String shareMessage,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => QuizShareSheet(
        title: title,
        shareMessage: shareMessage,
      ),
    );
  }

  Future<void> _copyAndNotify(
    BuildContext context, {
    String? channel,
  }) async {
    await Clipboard.setData(ClipboardData(text: shareMessage));
    if (!context.mounted) return;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          channel == null
              ? 'Quiz message copied to clipboard!'
              : 'Message copied — ready to share via $channel!',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colorScheme.outline,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.share_rounded,
                    color: AppTheme.primaryBlue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colorScheme.outline),
              ),
              child: Text(
                shareMessage,
                style: textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Share with friends via',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ShareTarget(
                  icon: Icons.chat_rounded,
                  label: 'WhatsApp',
                  color: Colors.green.shade700,
                  onTap: () => _copyAndNotify(context, channel: 'WhatsApp'),
                ),
                _ShareTarget(
                  icon: Icons.sms_rounded,
                  label: 'Messages',
                  color: AppTheme.primaryBlue,
                  onTap: () => _copyAndNotify(context, channel: 'Messages'),
                ),
                _ShareTarget(
                  icon: Icons.email_rounded,
                  label: 'Email',
                  color: AppTheme.accentRed,
                  onTap: () => _copyAndNotify(context, channel: 'Email'),
                ),
                _ShareTarget(
                  icon: Icons.copy_rounded,
                  label: 'Copy',
                  color: AppTheme.secondaryBlue,
                  onTap: () => _copyAndNotify(context),
                ),
              ],
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => _copyAndNotify(context),
              icon: const Icon(Icons.copy_all_rounded),
              label: const Text(
                'Copy Invite Message',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShareTarget extends StatelessWidget {
  const _ShareTarget({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
