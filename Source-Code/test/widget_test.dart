import 'package:flutter_test/flutter_test.dart';
import 'package:mealiva/main.dart';

void main() {
  testWidgets('Mealiva app renders login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MealivaApp());
    expect(find.text('Welcome to Mealiva'), findsOneWidget);
    expect(find.text('Log In'), findsOneWidget);
  });
}
