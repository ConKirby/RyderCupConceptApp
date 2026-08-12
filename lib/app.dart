import 'package:flutter/material.dart';

import 'pages/accessibility_page.dart';
import 'pages/map_page.dart';
import 'pages/settings_page.dart';
import 'pages/transport_page.dart';
import 'state/app_settings_controller.dart';
import 'theme/app_theme.dart';
import 'widgets/app_shell.dart';

class AdareApp extends StatelessWidget {
  const AdareApp({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return MaterialApp(
          title: 'Adare 2027 Field Guide',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(highContrast: settings.highContrast),
          builder: (context, child) {
            final media = MediaQuery.of(context);
            return MediaQuery(
              data: media.copyWith(
                textScaler: TextScaler.linear(settings.largeText ? 1.14 : 1),
                disableAnimations: settings.reduceMotion,
              ),
              child: child!,
            );
          },
          home: AdareHome(settings: settings),
        );
      },
    );
  }
}

class AdareHome extends StatefulWidget {
  const AdareHome({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  State<AdareHome> createState() => _AdareHomeState();
}

class _AdareHomeState extends State<AdareHome> {
  late AppSection _section;

  @override
  void initState() {
    super.initState();
    _section = widget.settings.defaultSection;
  }

  void _select(AppSection section) => setState(() => _section = section);

  @override
  Widget build(BuildContext context) {
    return AppShell(
      selected: _section,
      onSelected: _select,
      child: IndexedStack(
        index: _section.index,
        children: [
          MapPage(
            showMapDetail: widget.settings.showMapDetail,
            onOpenTransport: () => _select(AppSection.transport),
          ),
          const TransportPage(),
          const AccessibilityPage(),
          SettingsPage(settings: widget.settings),
        ],
      ),
    );
  }
}
