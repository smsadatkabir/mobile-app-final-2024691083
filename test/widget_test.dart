import 'package:flutter_test/flutter_test.dart';
import 'package:taste_trail/main.dart';

void main() {
  testWidgets('TasteTrail app starts successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TasteTrailApp());

    expect(find.text('Discover Delicious Food'), findsOneWidget);
  });
}
