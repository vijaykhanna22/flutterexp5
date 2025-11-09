// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_5/main.dart';

void main() {
  testWidgets('Local Transport Scheduler smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that the app bar title is present.
    expect(find.text('Local Transport Scheduler'), findsOneWidget);

    // Verify that transport items are present.
    expect(find.text('City Bus - Route 101'), findsOneWidget);
    expect(find.text('Metro Line 2'), findsOneWidget);

    // Tap the 'Check Schedule' button on the first item.
    await tester.tap(find.text('Check Schedule').first);
    await tester.pumpAndSettle(); // Wait for SnackBar to appear

    // Verify that the SnackBar appears.
    expect(find.text('Schedule checked for "City Bus - Route 101"'), findsOneWidget);
  });
}
