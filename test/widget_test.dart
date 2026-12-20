import 'package:flutter_test/flutter_test.dart';
import 'package:flashcard_quiz_app/main.dart';

void main() {
  testWidgets('Flashly app test', (WidgetTester tester) async {
    await tester.pumpWidget(const FlashlyApp());

    expect(find.text('Flashly'), findsOneWidget);
    expect(find.text('Welcome to Flashly 👋'), findsOneWidget);
  });
}
