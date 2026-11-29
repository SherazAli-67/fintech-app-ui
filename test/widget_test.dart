import 'package:fintech_app_ui/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Home screen shows total balance', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();
    expect(find.text('Total balance'), findsOneWidget);
    expect(find.text('Bessie Ortiz'), findsWidgets);
    expect(find.text('Transactions'), findsOneWidget);
  });
}
