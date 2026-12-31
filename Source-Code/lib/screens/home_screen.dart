import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/responsive_layout.dart';
import 'leaderboard_screen.dart';
import 'profile_screen.dart';
import 'quiz_instruction_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const List<_QuizCategory> _categories = [
    _QuizCategory(
      title: 'Basic First Aid',
      subtitle: '10 questions',
      icon: Icons.medical_services_rounded,
      accentColor: AppTheme.primaryBlue,
    ),
    _QuizCategory(
      title: 'CPR',
      subtitle: '10 questions',
      icon: Icons.favorite_rounded,
      accentColor: AppTheme.accentRed,
    ),
    _QuizCategory(
      title: 'Burns',
      subtitle: '8 questions',
      icon: Icons.local_fire_department_rounded,
      accentColor: AppTheme.accentRed,
    ),
    _QuizCategory(
      title: 'Bleeding',
      subtitle: '8 questions',
      icon: Icons.bloodtype_rounded,
      accentColor: AppTheme.primaryBlue,
    ),
    _QuizCategory(
      title: 'Fractures',
      subtitle: '8 questions',
      icon: Icons.healing_rounded,
      accentColor: AppTheme.primaryBlue,
    ),
  ];

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _bookmarkedTitles = {};
  String _searchQuery = '';
  bool _showBookmarkedOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_QuizCategory> get _filteredCategories {
    return HomeScreen._categories.where((category) {
      final matchesSearch = category.title
          .toLowerCase()
          .contains(_searchQuery.trim().toLowerCase());
      final matchesBookmark =
          !_showBookmarkedOnly || _bookmarkedTitles.contains(category.title);
      return matchesSearch && matchesBookmark;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final filtered = _filteredCategories;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Aidquiz',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.8),
        ),
        actions: [
          IconButton(
            tooltip: 'Leaderboard',
            icon: const Icon(Icons.emoji_events_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const LeaderboardScreen(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Profile',
            icon: const Icon(Icons.person_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const ProfileScreen(),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SettingsScreen(),
                ),
              );
            },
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
              padding: const EdgeInsets.all(22),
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
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.25),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.accentRed,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'DAILY CHALLENGE',
                      style: TextStyle(
                        color: AppTheme.pureWhite,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Welcome to Aidquiz',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.pureWhite,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Challenge yourself with quick, focused quizzes.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppTheme.pureWhite.withValues(alpha: 0.9),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const QuizInstructionScreen(
                            categoryTitle: 'Daily First Aid Quiz',
                            totalQuestions: 5,
                            timeLimitMinutes: 5,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_arrow_rounded),
                    label: const Text(
                      'Start Daily Quiz (5 Qs)',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search first aid topics or quizzes...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppTheme.primaryBlue,
                ),
                suffixIcon: _searchQuery.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear_rounded),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      ),
                filled: true,
                fillColor: AppTheme.pureWhite,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFDCE4F2)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: Color(0xFFDCE4F2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppTheme.primaryBlue,
                    width: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: !_showBookmarkedOnly,
                  selectedColor: AppTheme.primaryBlue.withValues(alpha: 0.14),
                  checkmarkColor: AppTheme.primaryBlue,
                  onSelected: (_) {
                    setState(() {
                      _showBookmarkedOnly = false;
                    });
                  },
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: Icon(
                    _showBookmarkedOnly
                        ? Icons.bookmark_rounded
                        : Icons.bookmark_outline_rounded,
                    size: 18,
                    color: AppTheme.accentRed,
                  ),
                  label: Text('Bookmarked (${_bookmarkedTitles.length})'),
                  selected: _showBookmarkedOnly,
                  selectedColor: AppTheme.accentRed.withValues(alpha: 0.14),
                  checkmarkColor: AppTheme.accentRed,
                  onSelected: (_) {
                    setState(() {
                      _showBookmarkedOnly = true;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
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
                  'Categories',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onSurface,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (filtered.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Column(
                  children: [
                    Icon(
                      _showBookmarkedOnly
                          ? Icons.bookmark_border_rounded
                          : Icons.search_off_rounded,
                      size: 48,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _showBookmarkedOnly
                          ? 'No bookmarked categories yet.'
                          : 'No matching topics found.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: ResponsiveHelper.gridColumns(context),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  mainAxisExtent: 158,
                ),
                itemBuilder: (context, index) {
                  final category = filtered[index];
                  final isBookmarked =
                      _bookmarkedTitles.contains(category.title);
                  return Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        final questionCount =
                            int.tryParse(category.subtitle.split(' ').first) ??
                                10;
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => QuizInstructionScreen(
                              categoryTitle: category.title,
                              totalQuestions: questionCount,
                              timeLimitMinutes: 5,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(9),
                                  decoration: BoxDecoration(
                                    color: category.accentColor
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    category.icon,
                                    size: 26,
                                    color: category.accentColor,
                                  ),
                                ),
                                IconButton(
                                  tooltip: isBookmarked
                                      ? 'Remove bookmark'
                                      : 'Bookmark',
                                  visualDensity: VisualDensity.compact,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  icon: Icon(
                                    isBookmarked
                                        ? Icons.bookmark_rounded
                                        : Icons.bookmark_border_rounded,
                                    color: isBookmarked
                                        ? AppTheme.accentRed
                                        : colorScheme.outline,
                                    size: 22,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (isBookmarked) {
                                        _bookmarkedTitles
                                            .remove(category.title);
                                      } else {
                                        _bookmarkedTitles.add(category.title);
                                      }
                                    });
                                  },
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  category.title,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  category.subtitle,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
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

class _QuizCategory {
  const _QuizCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
}
