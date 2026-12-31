import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  static const List<_FaqItem> _faqs = [
    _FaqItem(
      question: 'How do I start a quiz?',
      answer:
          'Go to the Home screen and tap any category card or the Start Daily Quiz (5 Qs) button to view the instructions and begin.',
    ),
    _FaqItem(
      question: 'Can I change my answer after selecting it?',
      answer:
          'Once you select an option, Aidquiz shows immediate feedback and locks that answer so you can learn as you go.',
    ),
    _FaqItem(
      question: 'What happens if the timer runs out?',
      answer:
          'The quiz automatically submits and shows your final score, percentage, and skipped question count on the Result screen.',
    ),
    _FaqItem(
      question: 'Is Aidquiz a replacement for medical training?',
      answer:
          'No. Aidquiz is for educational practice only. In a real emergency, always contact professional emergency services.',
    ),
    _FaqItem(
      question: 'How do I switch between Light and Dark mode?',
      answer:
          'Open Settings from the top-right gear icon on the Home screen and toggle Dark Mode under Appearance.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Help & Support',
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
                  'Frequently Asked Questions',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: List.generate(_faqs.length, (index) {
                  final faq = _faqs[index];
                  return Column(
                    children: [
                      ExpansionTile(
                        leading: const Icon(
                          Icons.help_outline_rounded,
                          color: AppTheme.primaryBlue,
                        ),
                        title: Text(
                          faq.question,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        childrenPadding:
                            const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        children: [
                          Text(
                            faq.answer,
                            style: textTheme.bodyMedium?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                      if (index < _faqs.length - 1) const Divider(height: 1),
                    ],
                  );
                }),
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
                  'Contact Information',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Card(
              child: Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE3EDFF),
                      child: Icon(
                        Icons.email_outlined,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    title: Text(
                      'Email Support',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('support@aidquiz.app'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFFFEBEE),
                      child: Icon(
                        Icons.phone_outlined,
                        color: AppTheme.accentRed,
                      ),
                    ),
                    title: Text(
                      'Helpline',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('+1 (800) 555-0199'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Color(0xFFE3EDFF),
                      child: Icon(
                        Icons.schedule_rounded,
                        color: AppTheme.primaryBlue,
                      ),
                    ),
                    title: Text(
                      'Support Hours',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Mon–Fri, 9:00 AM – 6:00 PM'),
                  ),
                ],
              ),
            ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FaqItem {
  const _FaqItem({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}
