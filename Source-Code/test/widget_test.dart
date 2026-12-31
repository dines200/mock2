import 'package:aidquiz/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Aidquiz app renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AidquizApp());

    expect(find.text('Aidquiz'), findsOneWidget);
    expect(find.text('Welcome to Aidquiz'), findsOneWidget);
  });
}
