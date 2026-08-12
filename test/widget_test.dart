import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ryder_cup_c_app/app.dart';
import 'package:ryder_cup_c_app/state/app_settings_controller.dart';

void main() {
  testWidgets('shows the four primary sections', (tester) async {
    final settings = AppSettingsController(defaultSection: AppSection.settings);

    await tester.pumpWidget(AdareApp(settings: settings));

    expect(find.text('ADARE FIELD GUIDE'), findsOneWidget);
    expect(find.text('MAP'), findsWidgets);
    expect(find.text('TRANSPORT'), findsWidgets);
    expect(find.text('ACCESS'), findsWidgets);
    expect(find.text('SETTINGS'), findsWidgets);
  });

  testWidgets('settings update the text scale', (tester) async {
    final settings = AppSettingsController(defaultSection: AppSection.settings);
    await tester.pumpWidget(AdareApp(settings: settings));

    expect(
      MediaQuery.of(
        tester.element(find.byType(Scaffold).first),
      ).textScaler.scale(10),
      10,
    );

    await tester.ensureVisible(find.text('Large text'));
    await tester.tap(find.text('Large text'));
    await tester.pump();

    expect(settings.largeText, isTrue);
  });
}
