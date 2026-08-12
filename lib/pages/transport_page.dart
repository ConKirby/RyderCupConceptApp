import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/content_widgets.dart';

class TransportPage extends StatelessWidget {
  const TransportPage({super.key});

  static const _steps = [
    (
      'Arrive at a rail hub',
      'Limerick Colbert or Limerick Junction, subject to your origin.',
    ),
    (
      'Follow event signs',
      'Staff and accessible wayfinding should direct spectators to the correct shuttle.',
    ),
    (
      'Take the dedicated shuttle',
      'Boarding point, frequency and journey time remain to be confirmed.',
    ),
    (
      'Enter through your assigned gate',
      'Check the final ticket and access guidance before travel.',
    ),
  ];

  static const _routes = [
    (
      'TR–01',
      'Train and shuttle',
      'Regional connections are expected through Limerick Colbert and Limerick Junction.',
      [
        ('Status', 'Event plan pending'),
        ('Good for', 'Intercity arrivals'),
        ('Access check', 'Step-free transfer'),
      ],
    ),
    (
      'TR–02',
      'Park and ride',
      'Multiple off-site locations are expected, with dedicated buses serving the venue.',
      [
        ('Status', 'Sites not published'),
        ('Good for', 'Regional car travel'),
        ('Access check', 'Blue Badge process'),
      ],
    ),
    (
      'TR–03',
      'Airport connections',
      'Shannon, Dublin, Cork and Kerry airports form the wider arrival network.',
      [
        ('Status', 'Connections pending'),
        ('Good for', 'International visitors'),
        ('Access check', 'Assisted transfers'),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            kicker: '02 / Getting there',
            title: 'Transport',
            description:
                'Start with the public transport route. Final event timetables, stops and park-and-ride sites will be added when confirmed.',
          ),
          const NoticePanel(
            label: 'Planning note',
            message:
                'This section is structural. Do not use it to make travel bookings yet.',
            warning: true,
          ),
          const SizedBox(height: 18),
          const _BoardHeading(),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 850 ? 4 : 1;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisExtent: columns == 1 ? 132 : 225,
                ),
                itemCount: _steps.length,
                itemBuilder: (context, index) => _JourneyStep(
                  number: index + 1,
                  title: _steps[index].$1,
                  description: _steps[index].$2,
                  showArrow: columns > 1 && index < _steps.length - 1,
                ),
              );
            },
          ),
          const SizedBox(height: 50),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 880 ? 3 : 1;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisExtent: 375,
                ),
                itemCount: _routes.length,
                itemBuilder: (context, index) {
                  final item = _routes[index];
                  return _RouteCard(
                    code: item.$1,
                    title: item.$2,
                    description: item.$3,
                    details: item.$4,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BoardHeading extends StatelessWidget {
  const _BoardHeading();

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 620;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.ink, width: 3)),
      ),
      child: narrow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Kicker('Recommended journey pattern'),
                const SizedBox(height: 7),
                Text(
                  'RAIL, THEN EVENT SHUTTLE',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Expanded(child: Kicker('Recommended journey pattern')),
                Text(
                  'RAIL, THEN EVENT SHUTTLE',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ],
            ),
    );
  }
}

class _JourneyStep extends StatelessWidget {
  const _JourneyStep({
    required this.number,
    required this.title,
    required this.description,
    required this.showArrow,
  });

  final int number;
  final String title;
  final String description;
  final bool showArrow;

  @override
  Widget build(BuildContext context) {
    final horizontal = MediaQuery.sizeOf(context).width < 850;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 14,
            height: 1.1,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 10),
        Text(description, style: Theme.of(context).textTheme.bodySmall),
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Stack(
        children: [
          horizontal
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StepNumber(number: number),
                    const SizedBox(width: 14),
                    Expanded(child: content),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StepNumber(number: number),
                    const SizedBox(height: 28),
                    content,
                  ],
                ),
          if (showArrow)
            const Positioned(
              top: 7,
              right: 0,
              child: Text(
                '→',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
            ),
        ],
      ),
    );
  }
}

class _StepNumber extends StatelessWidget {
  const _StepNumber({required this.number});

  final int number;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      color: AppColors.ink,
      child: Text(
        '$number',
        style: const TextStyle(
          color: AppColors.paper,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _RouteCard extends StatelessWidget {
  const _RouteCard({
    required this.code,
    required this.title,
    required this.description,
    required this.details,
  });

  final String code;
  final String title;
  final String description;
  final List<(String, String)> details;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(border: Border.all(color: AppColors.ink)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(code, color: AppColors.red),
          const SizedBox(height: 28),
          Text(
            title.toUpperCase(),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(fontSize: 13),
          ),
          const Spacer(),
          const Divider(height: 2, thickness: 2, color: AppColors.ink),
          for (final detail in details)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Theme.of(context).dividerColor),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 82,
                    child: Text(
                      detail.$1,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      detail.$2,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
