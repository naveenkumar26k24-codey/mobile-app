import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../models/report_tracking_milestone.dart';
import '../models/traffic_signal_report.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';

class ReportTrackingScreen extends StatelessWidget {
  const ReportTrackingScreen({
    super.key,
    required this.report,
  });

  final TrafficSignalReport report;

  ReportTrackingStage get _currentStage => switch (report.status) {
        SignalReportStatus.submitted => ReportTrackingStage.submitted,
        SignalReportStatus.underReview => ReportTrackingStage.underReview,
        SignalReportStatus.teamAssigned => ReportTrackingStage.assigned,
        SignalReportStatus.resolved => ReportTrackingStage.resolved,
      };

  int get _currentStageIndex =>
      SignalSyncData.reportTrackingMilestones.indexWhere(
        (milestone) => milestone.stage == _currentStage,
      );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report tracking'),
      ),
      body: PageFrame(
        maxWidth: 760,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(
              eyebrow: 'REPORT STATUS',
              title: 'Track your report',
              subtitle: 'Follow each step from submission through resolution.',
            ),
            const SizedBox(height: AppSpacing.large),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: AppSpacing.small,
                      runSpacing: AppSpacing.small,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          report.reportId,
                          style: theme.textTheme.titleLarge,
                        ),
                        _CurrentStatusBadge(status: report.status),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Text(
                      report.junctionName,
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      report.faultType,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    const Divider(height: 1),
                    const SizedBox(height: AppSpacing.medium),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                          color: colors.onSurfaceVariant,
                        ),
                        const SizedBox(width: AppSpacing.small),
                        Text(
                          'Reported ${report.dateLabel}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Progress timeline',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                const _SampleDataBadge(),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  children: [
                    for (var index = 0;
                        index < SignalSyncData.reportTrackingMilestones.length;
                        index++)
                      _TrackingTimelineTile(
                        milestone:
                            SignalSyncData.reportTrackingMilestones[index],
                        isLast: index ==
                            SignalSyncData.reportTrackingMilestones.length - 1,
                        isComplete: _isComplete(index),
                        isCurrent: _isCurrent(index),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'Updates are sample content for this frontend demonstration.',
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

  bool _isComplete(int index) =>
      index < _currentStageIndex ||
      (report.status == SignalReportStatus.resolved &&
          index == _currentStageIndex);

  bool _isCurrent(int index) =>
      index == _currentStageIndex &&
      report.status != SignalReportStatus.resolved;
}

class _TrackingTimelineTile extends StatelessWidget {
  const _TrackingTimelineTile({
    required this.milestone,
    required this.isLast,
    required this.isComplete,
    required this.isCurrent,
  });

  final ReportTrackingMilestone milestone;
  final bool isLast;
  final bool isComplete;
  final bool isCurrent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final stageColor = isComplete
        ? AppColors.successFor(theme)
        : isCurrent
            ? colors.primary
            : colors.outlineVariant;
    final connectorColor = isComplete
        ? AppColors.successFor(theme)
        : colors.outlineVariant;
    final isUpcoming = !isComplete && !isCurrent;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: isComplete || isCurrent
                        ? stageColor
                        : colors.surface,
                    shape: BoxShape.circle,
                    border: Border.all(color: stageColor, width: 2),
                  ),
                  child: Icon(
                    isComplete
                        ? Icons.check_rounded
                        : isCurrent
                            ? Icons.more_horiz_rounded
                            : Icons.circle,
                    size: isUpcoming ? 8 : 16,
                    color: isComplete || isCurrent
                        ? colors.onPrimary
                        : stageColor,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: connectorColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.medium),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                top: AppSpacing.xSmall,
                bottom: isLast ? 0 : AppSpacing.large,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          milestone.stage.label,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: isUpcoming ? colors.onSurfaceVariant : null,
                          ),
                        ),
                      ),
                      if (isCurrent) const _CurrentStepBadge(),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    isUpcoming ? 'Pending' : milestone.dateLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: isUpcoming ? colors.onSurfaceVariant : stageColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    isUpcoming
                        ? milestone.pendingRemarks
                        : milestone.remarks,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CurrentStatusBadge extends StatelessWidget {
  const _CurrentStatusBadge({required this.status});

  final SignalReportStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        status.label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _CurrentStepBadge extends StatelessWidget {
  const _CurrentStepBadge();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        'CURRENT',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colors.onPrimaryContainer,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _SampleDataBadge extends StatelessWidget {
  const _SampleDataBadge();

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
      child: Text(
        'SAMPLE DATA',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colors.onSecondaryContainer,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
