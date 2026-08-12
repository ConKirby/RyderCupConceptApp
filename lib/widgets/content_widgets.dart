import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ContentPage extends StatelessWidget {
  const ContentPage({super.key, required this.child, this.maxWidth = 1120});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontal = width < 600 ? 20.0 : 56.0;

    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          horizontal,
          width < 600 ? 34 : 64,
          horizontal,
          100,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: child,
          ),
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.kicker,
    required this.title,
    required this.description,
  });

  final String kicker;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.sizeOf(context).width < 600;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(bottom: 30),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.ink, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Kicker(kicker),
          const SizedBox(height: 12),
          Text(
            title.toUpperCase(),
            style: mobile
                ? Theme.of(context).textTheme.displayMedium
                : Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Text(
              description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}

class Kicker extends StatelessWidget {
  const Kicker(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: color ?? Theme.of(context).colorScheme.onSurface,
        fontSize: 10,
        letterSpacing: 1.5,
      ),
    );
  }
}

class NoticePanel extends StatelessWidget {
  const NoticePanel({
    super.key,
    required this.label,
    required this.message,
    this.warning = false,
  });

  final String label;
  final String message;
  final bool warning;

  @override
  Widget build(BuildContext context) {
    final vertical = MediaQuery.sizeOf(context).width < 620;
    final label = Container(
      width: vertical ? double.infinity : 160,
      padding: EdgeInsets.symmetric(
        horizontal: 18,
        vertical: vertical ? 11 : 18,
      ),
      color: warning ? AppColors.brass : Theme.of(context).colorScheme.primary,
      alignment: Alignment.centerLeft,
      child: Kicker(
        this.label,
        color: warning
            ? AppColors.ink
            : Theme.of(context).colorScheme.onPrimary,
      ),
    );

    final copy = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Text(
        message,
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
      ),
    );

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 28),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.onSurface,
          width: 2,
        ),
      ),
      child: vertical
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [label, copy],
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  label,
                  Expanded(child: copy),
                ],
              ),
            ),
    );
  }
}

class PendingTag extends StatelessWidget {
  const PendingTag(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.paperDeep,
        border: Border.all(color: AppColors.ink),
      ),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: AppColors.ink,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: .8,
        ),
      ),
    );
  }
}
