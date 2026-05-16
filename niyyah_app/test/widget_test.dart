// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:niyyah_app/main.dart';

void main() {
  testWidgets('App loads and transitions from splash to login choice', (WidgetTester tester) async {
    await tester.pumpWidget(const NiyyahApp());
    expect(find.text('Niyyah'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Login with Email'), findsOneWidget);
  });
}
