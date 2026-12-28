import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upaya/app.dart';
import 'package:upaya/pages/bottom_pages/profile_page.dart';

void main() {
  testWidgets('UPAYA application loads successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const UpayaApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('UPAYA'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
  });

  testWidgets('notification preference is loaded and saved', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({'notifications_enabled': false});

    await tester.pumpWidget(const MaterialApp(home: ProfilePage()));
    await tester.pumpAndSettle();

    final notificationSwitch = tester.widget<SwitchListTile>(
      find.byType(SwitchListTile),
    );
    expect(notificationSwitch.value, isFalse);

    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getBool('notifications_enabled'), isTrue);
  });
}
