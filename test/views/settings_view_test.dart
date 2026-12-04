import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/views/settings_view.dart';

void main() {
  group('SettingsView tests', () {
    testWidgets('displays the settings form', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SettingsView(),
        ),
      );

      expect(find.text('My Settings'), findsOneWidget);
      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Address'), findsOneWidget);
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('Receive Newsletter'), findsOneWidget);
      expect(find.text('Save Settings'), findsOneWidget);
    });
    testWidgets('changes the newsletter setting', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: SettingsView(),
        ),
      );

      SwitchListTile newsletterSwitch = tester.widget(
        find.byType(SwitchListTile),
      );

      expect(newsletterSwitch.value, isFalse);

      await tester.tap(find.byType(SwitchListTile));
      await tester.pump();

      newsletterSwitch = tester.widget(
        find.byType(SwitchListTile),
      );

      expect(newsletterSwitch.value, isTrue);
    });
  });
}
