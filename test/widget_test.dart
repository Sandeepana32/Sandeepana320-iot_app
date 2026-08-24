// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:iot_app/main.dart';

void main() {
  testWidgets('App starts at login and signs in to main navigation', (WidgetTester tester) async {
    await tester.pumpWidget(const RobotControlApp());

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Machine Control'), findsNothing);

    await tester.enterText(find.byType(TextField).at(0), 'operator@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('SIGN IN'));
    await tester.pumpAndSettle();

    expect(find.text('Machine Control'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('LOG OUT'));
    await tester.tap(find.text('LOG OUT'));
    await tester.pumpAndSettle();
    expect(find.text('Log out?'), findsOneWidget);

    await tester.tap(find.text('LOG OUT').last);
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
