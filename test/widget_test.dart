import 'package:flutter_test/flutter_test.dart';
import 'package:my_expense_lite/main.dart';
import 'package:my_expense_lite/services/database_service.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    final dbService = DatabaseService();
    await tester.pumpWidget(MyExpenseLiteApp(dbService: dbService));
    expect(find.text('MyExpenseLite'), findsOneWidget);
  });
}
