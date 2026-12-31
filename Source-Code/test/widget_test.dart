import 'package:aidquiz/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Splash transitions to welcome then home screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AidquizApp());

    expect(find.text('Aidquiz'), findsOneWidget);
    expect(find.text('Learn faster. Quiz smarter.'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2600));
    await tester.pumpAndSettle();

    expect(find.text('Welcome to Aidquiz'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Leaderboard'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });
}
