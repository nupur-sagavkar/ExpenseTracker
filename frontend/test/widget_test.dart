import 'package:expense_tracker/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App launches and shows title and seeded expenses', (
    WidgetTester tester,
  ) async {
    // Build our app, wrapped in a ProviderScope since it uses Riverpod.
    await tester.pumpWidget(const ProviderScope(child: App()));

    // Verify the app bar title is showing.
    expect(find.text('Expense Tracker'), findsOneWidget);

    // Verify the seeded expenses show up in the list.
    expect(find.text('Flutter Course'), findsOneWidget);
    expect(find.text('Cinema'), findsOneWidget);
  });

  testWidgets('Tapping the add button opens the new expense form', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: App()));

    // Tap the '+' icon in the app bar.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // The new-expense form should now be visible.
    expect(find.text('Save Expense'), findsOneWidget);
  });
}
