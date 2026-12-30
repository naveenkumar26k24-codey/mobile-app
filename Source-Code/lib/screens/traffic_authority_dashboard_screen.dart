import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../models/authority_report.dart';
import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../widgets/metric_card.dart';
import '../widgets/page_frame.dart';

class TrafficAuthorityDashboardScreen extends StatelessWidget {
  const TrafficAuthorityDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final reports = SignalSyncData.authorityReports;
    final totalReports = reports.length;
    final pendingReports = _countFor(reports, AuthorityReportStatus.pending);
    final verifiedReports = _countFor(reports, AuthorityReportStatus.verified);
    final assignedReports = _countFor(reports, AuthorityReportStatus.assigned);
    final resolvedReports = _countFor(reports, AuthorityReportStatus.resolved);
    final metrics = <Widget>[
      MetricCard(
        icon: Icons.assessment_outlined,
        value: '$totalReports',
        label: 'Total reports',
        footnote: 'Across all statuses',
        color: colors.primary,
      ),
      MetricCard(
        icon: Icons.pending_actions_rounded,
        value: '$pendingReports',
        label: 'Pending reports',
        footnote: 'Awaiting review',
        color: _statusColor(AuthorityReportStatus.pending, theme),
      ),
      MetricCard(
        icon: Icons.verified_outlined,
        value: '$verifiedReports',
        label: 'Verified reports',
        footnote: 'Confirmed issues',
        color: colors.secondary,
      ),
      MetricCard(
        icon: Icons.engineering_outlined,
        value: '$assignedReports',
        label: 'Assigned reports',
        footnote: 'With maintenance',
        color: colors.tertiary,
      ),
      MetricCard(
        icon: Icons.task_alt_rounded,
        value: '$resolvedReports',
        label: 'Resolved reports',
        footnote: 'Closed successfully',
        color: AppColors.successFor(theme),
      ),
    ];
    final statusCounts = {
      for (final status in AuthorityReportStatus.values)
        status: _countFor(reports, status),
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('SignalSync Authority'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.medium),
            child: Tooltip(
              message: 'Sample authority workspace',
              child: CircleAvatar(
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                child: const Icon(Icons.local_police_outlined),
              ),
            ),
          ),
        ],
      ),
      body: PageFrame(
        maxWidth: 1120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              eyebrow: 'OPERATIONS CENTER',
              title: 'Traffic Authority Dashboard',
              subtitle:
                  'Review citizen reports and coordinate signal response.',
              trailing: const _DeskStatusBadge(),
            ),
            const SizedBox(height: AppSpacing.large),
            _OperationsBanner(totalReports: totalReports),
            const SizedBox(height: AppSpacing.large),
            Text('Reports overview', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.medium),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = constraints.maxWidth >= 1000
                    ? 5
                    : constraints.maxWidth >= 650
                        ? 3
                        : 2;
                final spacing = AppSpacing.medium;
                final cardWidth = (constraints.maxWidth -
                        spacing * (columns - 1)) /
                    columns;

                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final metric in metrics)
                      SizedBox(width: cardWidth, child: metric),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.xLarge),
            Text('Analytics', style: theme.textTheme.titleLarge),
            const SizedBox(height: AppSpacing.medium),
            LayoutBuilder(
              builder: (context, constraints) {
                final distributionCard = _StatusDistributionCard(
                  counts: statusCounts,
                  total: totalReports,
                );
                final weeklyCard = const _WeeklyReportsCard();

                if (constraints.maxWidth >= 760) {
                  return SizedBox(
                    height: 282,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(child: distributionCard),
                        const SizedBox(width: AppSpacing.medium),
                        Expanded(child: weeklyCard),
                      ],
                    ),
                  );
                }

                return Column(
                  children: [
                    SizedBox(height: 282, child: distributionCard),
                    const SizedBox(height: AppSpacing.medium),
                    SizedBox(height: 282, child: weeklyCard),
                  ],
                );
              },
            ),
            const SizedBox(height: AppSpacing.xLarge),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    'Recent reports',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => Navigator.of(context)
                      .pushNamed(AppRoutes.authorityReportManagement),
                  icon: const Icon(Icons.manage_search_rounded),
                  label: const Text('Manage reports'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            for (final report in reports.take(5)) ...[
              _AuthorityReportTile(report: report),
              const SizedBox(height: AppSpacing.small),
            ],
            const SizedBox(height: AppSpacing.small),
            Text(
              'Dashboard statistics and reports use local sample data only.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  int _countFor(
    List<AuthorityReport> reports,
    AuthorityReportStatus status,
  ) {
    return reports.where((report) => report.status == status).length;
  }
}

class _DeskStatusBadge extends StatelessWidget {
  const _DeskStatusBadge();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.circle, size: 8, color: colors.secondary),
          const SizedBox(width: AppSpacing.xSmall),
          Text(
            'DEMO DESK',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: colors.onSecondaryContainer,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _OperationsBanner extends StatelessWidget {
  const _OperationsBanner({required this.totalReports});

  final int totalReports;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Row(
          children: [
            Icon(
              Icons.health_and_safety_rounded,
              color: colors.onPrimaryContainer,
              size: 28,
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Intersection response at a glance',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    '$totalReports sample reports across four workflow stages.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            Icon(
              Icons.bar_chart_rounded,
              color: colors.onPrimaryContainer,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusDistributionCard extends StatelessWidget {
  const _StatusDistributionCard({
    required this.counts,
    required this.total,
  });

  final Map<AuthorityReportStatus, int> counts;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statuses = AuthorityReportStatus.values;
    final chartValues = statuses.map((status) => counts[status] ?? 0).toList();
    final chartColors = statuses
        .map((status) => _statusColor(status, theme))
        .toList();
    final semanticsLabel = statuses
        .map(
          (status) =>
              '${counts[status] ?? 0} ${status.label.toLowerCase()}',
        )
        .join(', ');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reports by status', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Current workload distribution',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Expanded(
              child: Semantics(
                label: 'Reports by status: $semanticsLabel.',
                child: Row(
                  children: [
                    _StatusDonutChart(
                      values: chartValues,
                      colors: chartColors,
                      total: total,
                    ),
                    const SizedBox(width: AppSpacing.small),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (final status in statuses)
                            _StatusLegendRow(
                              status: status,
                              count: counts[status] ?? 0,
                              color: _statusColor(status, theme),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusDonutChart extends StatelessWidget {
  const _StatusDonutChart({
    required this.values,
    required this.colors,
    required this.total,
  });

  final List<int> values;
  final List<Color> colors;
  final int total;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: 132,
      height: 132,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size.square(132),
            painter: _StatusDonutPainter(
              values: values,
              colors: colors,
              trackColor: colorScheme.surfaceContainerHighest,
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$total',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(
                'reports',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusDonutPainter extends CustomPainter {
  const _StatusDonutPainter({
    required this.values,
    required this.colors,
    required this.trackColor,
  });

  final List<int> values;
  final List<Color> colors;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 18.0;
    final center = size.center(Offset.zero);
    final shortestSide =
        size.width < size.height ? size.width : size.height;
    final radius = (shortestSide - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final total = values.fold<int>(0, (sum, value) => sum + value);
    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    if (total == 0) return;

    var startAngle = -math.pi / 2;
    for (var index = 0; index < values.length; index++) {
      final sweepAngle = values[index] / total * math.pi * 2;
      final paint = Paint()
        ..color = colors[index]
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;
      canvas.drawArc(rect, startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _StatusDonutPainter oldDelegate) => true;
}

class _StatusLegendRow extends StatelessWidget {
  const _StatusLegendRow({
    required this.status,
    required this.count,
    required this.color,
  });

  final AuthorityReportStatus status;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xSmall),
      child: Row(
        children: [
          Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(status.label, style: theme.textTheme.bodySmall),
          ),
          Text(
            '$count',
            style: theme.textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}

class _WeeklyReportsCard extends StatelessWidget {
  const _WeeklyReportsCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Weekly report volume', style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Reports received by day',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Expanded(
              child: Semantics(
                label: 'Weekly reports: ${SignalSyncData.weeklyReportCounts.map(
                  (entry) => '${entry.dayLabel} ${entry.count}',
                ).join(', ')}.',
                child: CustomPaint(
                  painter: _WeeklyReportsPainter(
                    data: SignalSyncData.weeklyReportCounts,
                    barColor: colors.primary,
                    highlightColor: colors.secondary,
                    gridColor: colors.outlineVariant,
                    labelColor: colors.onSurfaceVariant,
                    textStyle:
                        theme.textTheme.labelSmall ?? const TextStyle(),
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeeklyReportsPainter extends CustomPainter {
  const _WeeklyReportsPainter({
    required this.data,
    required this.barColor,
    required this.highlightColor,
    required this.gridColor,
    required this.labelColor,
    required this.textStyle,
  });

  final List<WeeklyReportCount> data;
  final Color barColor;
  final Color highlightColor;
  final Color gridColor;
  final Color labelColor;
  final TextStyle textStyle;

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    const topPadding = 18.0;
    const bottomPadding = 24.0;
    const horizontalPadding = 4.0;
    final chartWidth = size.width - horizontalPadding * 2;
    final chartHeight = size.height - topPadding - bottomPadding;
    final baseline = topPadding + chartHeight;
    final maximum = data.fold<int>(
      0,
      (largest, entry) =>
          entry.count > largest ? entry.count : largest,
    );
    if (maximum == 0) return;

    final gridPaint = Paint()
      ..color = gridColor
      ..strokeWidth = 1;
    for (var line = 1; line <= 3; line++) {
      final y = topPadding + chartHeight * line / 4;
      canvas.drawLine(
        Offset(horizontalPadding, y),
        Offset(size.width - horizontalPadding, y),
        gridPaint,
      );
    }

    final slotWidth = chartWidth / data.length;
    final barWidth = slotWidth * 0.52;
    for (var index = 0; index < data.length; index++) {
      final entry = data[index];
      final barHeight = chartHeight * entry.count / maximum;
      final x = horizontalPadding +
          slotWidth * index +
          (slotWidth - barWidth) / 2;
      final barRect = Rect.fromLTWH(
        x,
        baseline - barHeight,
        barWidth,
        barHeight,
      );
      final barPaint = Paint()
        ..color = index == data.length - 1 ? highlightColor : barColor;
      canvas.drawRRect(
        RRect.fromRectAndRadius(barRect, const Radius.circular(5)),
        barPaint,
      );

      _paintLabel(
        canvas,
        '${entry.count}',
        Offset(x + barWidth / 2, baseline - barHeight - 14),
        textStyle.copyWith(color: labelColor),
      );
      _paintLabel(
        canvas,
        entry.dayLabel,
        Offset(
          horizontalPadding + slotWidth * index + slotWidth / 2,
          size.height - bottomPadding + 5,
        ),
        textStyle.copyWith(color: labelColor),
      );
    }
  }

  void _paintLabel(
    Canvas canvas,
    String text,
    Offset position,
    TextStyle style,
  ) {
    final textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout();
    textPainter.paint(
      canvas,
      Offset(
        position.dx - textPainter.width / 2,
        position.dy,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _WeeklyReportsPainter oldDelegate) => true;
}

class _AuthorityReportTile extends StatelessWidget {
  const _AuthorityReportTile({required this.report});

  final AuthorityReport report;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final statusColor = _statusColor(report.status, theme);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: statusColor.withValues(alpha: 0.12),
              foregroundColor: statusColor,
              child: Icon(_statusIcon(report.status)),
            ),
            const SizedBox(width: AppSpacing.medium),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppSpacing.small,
                    runSpacing: AppSpacing.xSmall,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        report.reportId,
                        style: theme.textTheme.titleSmall,
                      ),
                      _ReportStatusBadge(
                        status: report.status,
                        color: statusColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    report.faultType,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    report.remarks,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xSmall),
                      Expanded(
                        child: Text(
                          report.junctionName,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Row(
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xSmall),
                      Expanded(
                        child: Text(
                          report.dateLabel,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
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

class _ReportStatusBadge extends StatelessWidget {
  const _ReportStatusBadge({
    required this.status,
    required this.color,
  });

  final AuthorityReportStatus status;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

Color _statusColor(AuthorityReportStatus status, ThemeData theme) {
  final colors = theme.colorScheme;

  return switch (status) {
    AuthorityReportStatus.pending => theme.brightness == Brightness.dark
        ? colors.tertiary
        : AppColors.amber,
    AuthorityReportStatus.verified => colors.secondary,
    AuthorityReportStatus.assigned => colors.primary,
    AuthorityReportStatus.resolved => AppColors.successFor(theme),
  };
}

IconData _statusIcon(AuthorityReportStatus status) {
  return switch (status) {
    AuthorityReportStatus.pending => Icons.pending_actions_rounded,
    AuthorityReportStatus.verified => Icons.verified_outlined,
    AuthorityReportStatus.assigned => Icons.engineering_outlined,
    AuthorityReportStatus.resolved => Icons.task_alt_rounded,
  };
}
