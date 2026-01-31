import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fund/main.dart';

void main() {
  testWidgets('Add amount updates total and transaction list',
      (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(FundApp());

    // Navigate to HomePage (assuming app starts at login)
    // Enter a valid email and password, then login
    await tester.enterText(find.byType(TextField).first, 'test@email.com');
    await tester.enterText(find.byType(TextField).at(1), 'password123');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    // Verify initial total amount is 0.00
    expect(find.text('Total Amount'), findsOneWidget);
    expect(find.text('\$0.00'), findsOneWidget);

    // Enter amount and add
    await tester.enterText(find.byType(TextField).first, '50');
    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pump();

    // Verify total amount updated
    expect(find.text('\$50.00'), findsOneWidget);

    // Verify transaction added to list
    expect(find.text('+\$50.00'), findsOneWidget);
  });

  testWidgets('Reset button clears total and transactions',
      (WidgetTester tester) async {
    await tester.pumpWidget(FundApp());

    // Navigate to HomePage
    await tester.enterText(find.byType(TextField).first, 'test@email.com');
    await tester.enterText(find.byType(TextField).at(1), 'password123');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    // Add an amount
    await tester.enterText(find.byType(TextField).first, '100');
    await tester.tap(find.byType(ElevatedButton).first);
    await tester.pump();

    // Tap reset button in app bar
    await tester.tap(find.byIcon(Icons.delete));
    await tester.pump();

    // Verify total amount reset
    expect(find.text('\$0.00'), findsOneWidget);

    // Verify transaction list is empty
    expect(find.text('No transactions yet'), findsOneWidget);
  });
}
