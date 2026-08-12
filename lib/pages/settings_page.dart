import 'package:flutter/material.dart';

import '../state/app_settings_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/content_widgets.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key, required this.settings});

  final AppSettingsController settings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        return ContentPage(
          maxWidth: 820,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                kicker: '04 / Your copy',
                title: 'Settings',
                description: 'Preferences are saved on this device.',
              ),
              const SizedBox(height: 38),
              const _SettingsHeading('Display'),
              _SwitchSetting(
                title: 'Large text',
                description: 'Increase text throughout the guide.',
                value: settings.largeText,
                onChanged: settings.setLargeText,
              ),
              _SwitchSetting(
                title: 'High contrast',
                description: 'Use black, white and strong outlines.',
                value: settings.highContrast,
                onChanged: settings.setHighContrast,
              ),
              _SwitchSetting(
                title: 'Reduce motion',
                description: 'Limit interface transitions.',
                value: settings.reduceMotion,
                onChanged: settings.setReduceMotion,
              ),
              _SwitchSetting(
                title: 'Show base map detail',
                description:
                    'Display roads and place names behind the location markers.',
                value: settings.showMapDetail,
                onChanged: settings.setShowMapDetail,
              ),
              const SizedBox(height: 42),
              const _SettingsHeading('Start-up'),
              _SelectSetting(
                title: 'Open the guide on',
                description: 'Choose the first section shown on return.',
                value: settings.defaultSection,
                onChanged: settings.setDefaultSection,
              ),
              const SizedBox(height: 42),
              const _SettingsHeading('Offline use'),
              const _UnavailableSetting(),
              const SizedBox(height: 34),
              OutlinedButton(
                onPressed: () async {
                  await settings.reset();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Preferences reset.')),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.onSurface,
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.onSurface,
                    width: 2,
                  ),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w900),
                ),
                child: const Text('RESET PREFERENCES'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SettingsHeading extends StatelessWidget {
  const _SettingsHeading(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.ink, width: 3),
          bottom: BorderSide(color: AppColors.stone),
        ),
      ),
      child: Text(
        text.toUpperCase(),
        style: Theme.of(context).textTheme.titleLarge,
      ),
    );
  }
}

class _SwitchSetting extends StatelessWidget {
  const _SwitchSetting({
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      child: Container(
        constraints: const BoxConstraints(minHeight: 82),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Theme.of(context).dividerColor),
          ),
        ),
        child: SwitchListTile(
          value: value,
          onChanged: onChanged,
          contentPadding: EdgeInsets.zero,
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              description,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectSetting extends StatelessWidget {
  const _SelectSetting({
    required this.title,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final String description;
  final AppSection value;
  final ValueChanged<AppSection> onChanged;

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 600;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
        const SizedBox(height: 5),
        Text(description, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
    final select = DropdownButtonFormField<AppSection>(
      initialValue: value,
      isExpanded: true,
      decoration: const InputDecoration(),
      items: const [
        DropdownMenuItem(value: AppSection.map, child: Text('Map')),
        DropdownMenuItem(value: AppSection.transport, child: Text('Transport')),
        DropdownMenuItem(
          value: AppSection.accessibility,
          child: Text('Accessibility'),
        ),
        DropdownMenuItem(value: AppSection.settings, child: Text('Settings')),
      ],
      onChanged: (next) {
        if (next != null) onChanged(next);
      },
    );

    return Container(
      constraints: const BoxConstraints(minHeight: 90),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [copy, const SizedBox(height: 14), select],
            )
          : Row(
              children: [
                Expanded(child: copy),
                const SizedBox(width: 28),
                SizedBox(width: 210, child: select),
              ],
            ),
    );
  }
}

class _UnavailableSetting extends StatelessWidget {
  const _UnavailableSetting();

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 82),
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Download event map',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 5),
                Text(
                  'Not available in this scaffold.',
                  style: TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          PendingTag('Coming later'),
        ],
      ),
    );
  }
}
