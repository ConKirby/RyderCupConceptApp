import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ryder_cup_c_app/app.dart';
import 'package:ryder_cup_c_app/state/app_settings_controller.dart';

void main() {
  Future<void> renderAt(
    WidgetTester tester,
    Size size,
    String goldenName,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    final settings = AppSettingsController(showMapDetail: false);
    await tester.pumpWidget(AdareApp(settings: settings));
    await tester.pump();

    await expectLater(
      find.byType(AdareHome),
      matchesGoldenFile('goldens/$goldenName.png'),
    );
  }

  testWidgets('desktop map layout', (tester) async {
    await renderAt(tester, const Size(1440, 900), 'map_desktop');
  });

  testWidgets('mobile map layout', (tester) async {
    await renderAt(tester, const Size(390, 844), 'map_mobile');
  });
}
