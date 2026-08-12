import 'package:flutter/material.dart';

import '../state/app_settings_controller.dart';
import '../theme/app_theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.selected,
    required this.onSelected,
    required this.child,
  });

  final AppSection selected;
  final ValueChanged<AppSection> onSelected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desktop = constraints.maxWidth >= 860;

        return Scaffold(
          body: Column(
            children: [
              const _Masthead(),
              Expanded(
                child: Row(
                  children: [
                    if (desktop)
                      _SectionRail(selected: selected, onSelected: onSelected),
                    Expanded(child: child),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: desktop
              ? null
              : _BottomNavigation(selected: selected, onSelected: onSelected),
        );
      },
    );
  }
}

class _Masthead extends StatelessWidget {
  const _Masthead();

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 600;

    return Semantics(
      container: true,
      header: true,
      label: 'Adare 2027 Field Guide',
      child: Container(
        height: wide ? 78 : 68,
        decoration: const BoxDecoration(
          color: AppColors.ink,
          border: Border(bottom: BorderSide(color: AppColors.brass, width: 6)),
        ),
        child: Row(
          children: [
            Container(
              width: wide ? 76 : 62,
              alignment: Alignment.center,
              color: AppColors.brass,
              child: const Text(
                'A27',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -.8,
                ),
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ADARE FIELD GUIDE',
                    style: TextStyle(
                      color: AppColors.paper,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'RYDER CUP · 13–19 SEPTEMBER 2027',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Color(0xFFD8D4C9),
                      fontSize: 10,
                      letterSpacing: .25,
                    ),
                  ),
                ],
              ),
            ),
            if (wide)
              Container(
                height: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                decoration: const BoxDecoration(
                  border: Border(left: BorderSide(color: Color(0xFF536053))),
                ),
                child: const Row(
                  children: [
                    SizedBox(
                      width: 9,
                      height: 9,
                      child: ColoredBox(color: AppColors.brass),
                    ),
                    SizedBox(width: 9),
                    Text(
                      'PLANNING EDITION',
                      style: TextStyle(
                        color: AppColors.paper,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _SectionRail extends StatelessWidget {
  const _SectionRail({required this.selected, required this.onSelected});

  final AppSection selected;
  final ValueChanged<AppSection> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: AppColors.paperDeep,
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'FIELD SECTIONS',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 2, thickness: 2, color: AppColors.ink),
          for (final section in AppSection.values)
            _RailItem(
              section: section,
              selected: selected == section,
              onTap: () => onSelected(section),
            ),
          const Spacer(),
          const Divider(height: 2, thickness: 2, color: AppColors.ink),
          const SizedBox(height: 13),
          const Text(
            'INFORMATION STATUS',
            style: TextStyle(
              color: AppColors.muted,
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: .9,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Scaffold / not for travel',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 7),
          Text(
            'Routes, times and access arrangements require organiser confirmation.',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.section,
    required this.selected,
    required this.onTap,
  });

  final AppSection section;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final number = (section.index + 1).toString().padLeft(2, '0');

    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? Theme.of(context).colorScheme.primary
            : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Theme.of(context).dividerColor),
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  child: Text(
                    number,
                    style: TextStyle(
                      color: selected
                          ? Theme.of(context).colorScheme.onPrimary
                          : null,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    _sectionLabel(section).toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected
                          ? Theme.of(context).colorScheme.onPrimary
                          : null,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({required this.selected, required this.onSelected});

  final AppSection selected;
  final ValueChanged<AppSection> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72 + MediaQuery.paddingOf(context).bottom,
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      decoration: const BoxDecoration(
        color: AppColors.ink,
        border: Border(top: BorderSide(color: AppColors.brass, width: 4)),
      ),
      child: Row(
        children: [
          for (final section in AppSection.values)
            Expanded(
              child: Semantics(
                selected: selected == section,
                button: true,
                label: _sectionLabel(section),
                child: InkWell(
                  onTap: () => onSelected(section),
                  child: ColoredBox(
                    color: selected == section
                        ? AppColors.brass
                        : Colors.transparent,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _sectionIcon(section),
                            color: selected == section
                                ? AppColors.ink
                                : AppColors.paper,
                            size: 20,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _shortSectionLabel(section).toUpperCase(),
                            style: TextStyle(
                              color: selected == section
                                  ? AppColors.ink
                                  : AppColors.paper,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: .4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

String _sectionLabel(AppSection section) => switch (section) {
  AppSection.map => 'Map',
  AppSection.transport => 'Transport',
  AppSection.accessibility => 'Accessibility',
  AppSection.settings => 'Settings',
};

String _shortSectionLabel(AppSection section) => switch (section) {
  AppSection.accessibility => 'Access',
  _ => _sectionLabel(section),
};

IconData _sectionIcon(AppSection section) => switch (section) {
  AppSection.map => Icons.location_on_outlined,
  AppSection.transport => Icons.swap_horiz,
  AppSection.accessibility => Icons.accessible_forward,
  AppSection.settings => Icons.tune,
};
