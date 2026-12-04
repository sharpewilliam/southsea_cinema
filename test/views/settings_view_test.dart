import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/views/settings_view.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  group('SettingsView tests', () {
    setUp(() {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.empty();
    });

    testWidgets('displays the settings form', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: SettingsView(
            themeMode: ThemeMode.dark,
            onThemeChanged: (ThemeMode mode) async {},
          ),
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
        MaterialApp(
          home: SettingsView(
            themeMode: ThemeMode.dark,
            onThemeChanged: (ThemeMode mode) async {},
          ),
        ),
      );

      SwitchListTile newsletterSwitch = tester.widget(
        find.widgetWithText(SwitchListTile, 'Receive Newsletter'),
      );

      expect(newsletterSwitch.value, isFalse);

      await tester.tap(
        find.widgetWithText(SwitchListTile, 'Receive Newsletter'),
      );
      await tester.pump();

      newsletterSwitch = tester.widget(
        find.widgetWithText(SwitchListTile, 'Receive Newsletter'),
      );

      expect(newsletterSwitch.value, isTrue);
    });

    testWidgets('saves the entered settings', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: SettingsView(
            themeMode: ThemeMode.dark,
            onThemeChanged: (ThemeMode mode) async {},
          ),
        ),
      );

      await tester.enterText(
        find.byType(TextField).at(0),
        'Alex Smith',
      );

      await tester.tap(find.text('Save Settings'));
      await tester.pumpAndSettle();

      expect(
        find.text('Settings saved for Alex Smith'),
        findsOneWidget,
      );
    });
  });
}
