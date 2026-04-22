import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_banking_app/main.dart';

void main() {
  testWidgets('renders the banking home shell', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Transactions'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });
}
