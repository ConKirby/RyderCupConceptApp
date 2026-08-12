import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/content_widgets.dart';

class AccessibilityPage extends StatelessWidget {
  const AccessibilityPage({super.key});

  static const _topics = [
    (
      'AC–01',
      'Mobility and step-free routes',
      'Final information should cover accessible parking and shuttle booking, drop-off points, terrain, viewing platforms and mobility-aid charging.',
      'Details pending',
    ),
    (
      'AC–02',
      'Sensory access',
      'Publish quiet spaces, hearing-loop locations, captioning, audio description and clear information about noise and crowd density.',
      'Details pending',
    ),
    (
      'AC–03',
      'Personal assistance',
      'Explain companion ticketing, assistance-dog facilities and where visitors can request human support throughout the journey.',
      'Details pending',
    ),
    (
      'AC–04',
      'Accessible facilities',
      'Show accessible toilets, Changing Places facilities, medical points, rest areas and food outlets directly on the event map.',
      'Details pending',
    ),
    (
      'AC–05',
      'Contact and escalation',
      'A staffed phone number, text channel and email route should appear here once the official spectator support service opens.',
      'Contact pending',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ContentPage(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            kicker: '03 / Plan your visit',
            title: 'Accessibility',
            description:
                'Access information should be specific, practical and available before a visitor commits to travel.',
          ),
          const NoticePanel(
            label: 'Design principle',
            message:
                'Every route description should state distance, surface, gradient, seating and assistance—not simply say “accessible”.',
          ),
          const SizedBox(height: 24),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth < 800) {
                return Column(
                  children: [
                    for (final topic in _topics) _AccessTopic(topic: topic),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 230, child: _ContentsList()),
                  const SizedBox(width: 70),
                  Expanded(
                    child: Column(
                      children: [
                        for (final topic in _topics) _AccessTopic(topic: topic),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ContentsList extends StatelessWidget {
  const _ContentsList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 3, thickness: 3, color: AppColors.ink),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 13),
          child: Kicker('On this page'),
        ),
        for (final topic in AccessibilityPage._topics)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: Theme.of(context).dividerColor),
              ),
            ),
            child: Text(
              topic.$2,
              style: const TextStyle(
                color: AppColors.moss,
                fontSize: 12,
                height: 1.25,
                fontWeight: FontWeight.w800,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
      ],
    );
  }
}

class _AccessTopic extends StatelessWidget {
  const _AccessTopic({required this.topic});

  final (String, String, String, String) topic;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      header: true,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(bottom: 38),
        margin: const EdgeInsets.only(bottom: 38),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.ink, width: 2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Kicker(topic.$1, color: AppColors.red),
            const SizedBox(height: 16),
            Text(
              topic.$2.toUpperCase(),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(
              topic.$3,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 14),
            PendingTag(topic.$4),
          ],
        ),
      ),
    );
  }
}
