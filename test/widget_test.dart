import 'package:flutter_test/flutter_test.dart';

import 'package:teampulse_1/app.dart';

void main() {
  testWidgets('TeamPulseApp shows the welcome message', (
    WidgetTester tester,
  ) async {
    // Build the app and trigger a frame.
    await tester.pumpWidget(const TeamPulseApp());

    // Verify that the welcome text is displayed.
    expect(find.text('Welcome to TeamPulse'), findsOneWidget);
  });

  testWidgets('MissingConfigApp explains how to add env.json', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MissingConfigApp());

    expect(find.textContaining('Supabase settings are missing'), findsOneWidget);
    expect(find.textContaining('--dart-define-from-file=env.json'), findsOneWidget);
  });
}
