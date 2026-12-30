import 'package:flutter/material.dart';

enum TrafficIllustrationKind {
  signal,
  location,
  progress,
}

class TrafficReportIllustration extends StatelessWidget {
  const TrafficReportIllustration({
    super.key,
    required this.kind,
    this.height = 230,
  });

  final TrafficIllustrationKind kind;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final (icon, badgeIcon, badgeColor) = switch (kind) {
      TrafficIllustrationKind.signal => (
          Icons.traffic_rounded,
          Icons.warning_amber_rounded,
          colors.tertiaryContainer,
        ),
      TrafficIllustrationKind.location => (
          Icons.location_on_rounded,
          Icons.add_location_alt_rounded,
          colors.secondaryContainer,
        ),
      TrafficIllustrationKind.progress => (
          Icons.assignment_turned_in_rounded,
          Icons.check_rounded,
          colors.secondaryContainer,
        ),
    };

    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                colors.primaryContainer,
                colors.secondaryContainer,
              ],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                left: -34,
                top: -62,
                child: _SoftCircle(
                  size: 166,
                  color: colors.surface.withValues(alpha: 0.28),
                ),
              ),
              Positioned(
                right: -28,
                bottom: -84,
                child: _SoftCircle(
                  size: 210,
                  color: colors.surface.withValues(alpha: 0.28),
                ),
              ),
              Positioned(
                left: 20,
                bottom: 20,
                child: _MiniStatus(
                  icon: Icons.circle,
                  color: colors.secondary,
                  label: 'SignalSync',
                ),
              ),
              Positioned(
                right: 20,
                top: 20,
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.near_me_rounded,
                    color: colors.primary,
                    size: 21,
                  ),
                ),
              ),
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: colors.surface,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: [
                    BoxShadow(
                      color: colors.primary.withValues(alpha: 0.12),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: kind == TrafficIllustrationKind.location
                      ? colors.error
                      : colors.primary,
                  size: 84,
                ),
              ),
              Positioned(
                right: 72,
                bottom: 50,
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.surface, width: 3),
                  ),
                  child: Icon(
                    badgeIcon,
                    color: kind == TrafficIllustrationKind.signal
                        ? colors.onTertiaryContainer
                        : colors.onSecondaryContainer,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SoftCircle extends StatelessWidget {
  const _SoftCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _MiniStatus extends StatelessWidget {
  const _MiniStatus({
    required this.icon,
    required this.color,
    required this.label,
  });

  final IconData icon;
  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 9, color: color),
            const SizedBox(width: 7),
            Text(label, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
