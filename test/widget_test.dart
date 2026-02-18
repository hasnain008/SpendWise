import 'package:flutter_test/flutter_test.dart';
import 'package:spendwise/main.dart';

void main() {
  testWidgets('SpendWise loads main tabs', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('SpendWise'), findsOneWidget);
    expect(find.text('Transactions'), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
