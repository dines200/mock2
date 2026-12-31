import 'package:aidquiz/app.dart';
import 'package:aidquiz/screens/main_navigation_screen.dart';
import 'package:aidquiz/screens/quiz_question_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Splash -> Welcome -> MainNavigationScreen flow works',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AidquizApp());

    expect(find.text('Aidquiz'), findsOneWidget);
    expect(find.text('Learn faster. Quiz smarter.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Aidquiz'), findsOneWidget);
    await tester.ensureVisible(find.text('Get Started'));
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Leaderboard'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between all 5 tabs',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MainNavigationScreen()),
    );

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Sorted by Highest Score'), findsOneWidget);

    await tester.tap(find.text('Leaderboard'));
    await tester.pumpAndSettle();
    expect(find.text('Top Learners'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Progress'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('App Information'), findsOneWidget);
  });

  testWidgets('Search bar filters quiz categories on HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: MainNavigationScreen()),
    );

    await tester.enterText(find.byType(TextField), 'Burns');
    await tester.pumpAndSettle();

    expect(
      find.descendant(
        of: find.byType(Card),
        matching: find.text('Burns'),
      ),
      findsOneWidget,
    );
    expect(find.text('CPR'), findsNothing);
  });

  testWidgets('Quiz flow: answer selection, feedback, navigation, and result',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: QuizQuestionScreen(categoryTitle: 'Daily First Aid Quiz'),
      ),
    );

    expect(find.text('Question 1 of 5'), findsOneWidget);

    await tester.tap(find.text('Check that the scene is safe'));
    await tester.pumpAndSettle();

    expect(find.text('Correct!'), findsOneWidget);

    await tester.tap(find.text('Next Question'));
    await tester.pumpAndSettle();

    expect(find.text('Question 2 of 5'), findsOneWidget);

    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();

    expect(find.text('Question 1 of 5'), findsOneWidget);
  });
}
