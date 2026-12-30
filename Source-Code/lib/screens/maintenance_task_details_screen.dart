import 'package:flutter/material.dart';

import '../models/maintenance_task.dart';
import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';
import '../widgets/signal_photo_preview.dart';

class MaintenanceTaskDetailsScreen extends StatelessWidget {
  const MaintenanceTaskDetailsScreen({
    super.key,
    required this.task,
    required this.onUpdateProgress,
  });

  final MaintenanceTask task;
  final ValueChanged<MaintenanceTask> onUpdateProgress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Maintenance task')),
      body: PageFrame(
        maxWidth: 880,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              eyebrow: 'FIELD TASK · ${task.taskId}',
              title: 'Report details',
              subtitle: 'Review the report and authority handoff before heading out.',
            ),
            const SizedBox(height: AppSpacing.large),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TaskDetailValue(
                      label: 'Report ID',
                      value: task.reportId,
                      icon: Icons.receipt_long_outlined,
                    ),
                    const Divider(height: AppSpacing.large),
                    _TaskDetailValue(
                      label: 'Junction name',
                      value: task.junctionName,
                      icon: Icons.traffic_rounded,
                    ),
                    const Divider(height: AppSpacing.large),
                    _TaskDetailValue(
                      label: 'Fault category',
                      value: task.faultType,
                      icon: Icons.warning_amber_rounded,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Description', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.small),
                    Text(
                      task.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Original report photograph',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      'Sample photo preview for this frontend demonstration.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 560),
                        child: AspectRatio(
                          aspectRatio: 16 / 10,
                          child: LayoutBuilder(
                            builder: (context, constraints) =>
                                SignalPhotoPreview(
                              faultType: task.faultType,
                              photoCaption: task.photoCaption,
                              width: constraints.maxWidth,
                              height: constraints.maxHeight,
                              onTap: () => _showPhotoPreview(context),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Location', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.small),
                    _TaskDetailValue(
                      label: 'Junction',
                      value: task.junctionName,
                      icon: Icons.location_on_outlined,
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    _TaskDetailValue(
                      label: 'Area',
                      value: task.locationLabel,
                      icon: Icons.map_outlined,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Card(
              color: colors.secondaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.assignment_turned_in_outlined,
                          color: colors.onSecondaryContainer,
                        ),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(
                          child: Text(
                            'Authority remarks',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: colors.onSecondaryContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Text(
                      task.authorityRemarks,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSecondaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            OutlinedButton.icon(
              onPressed: () => onUpdateProgress(task),
              icon: const Icon(Icons.edit_note_rounded),
              label: const Text('Update repair progress'),
            ),
            const SizedBox(height: AppSpacing.small),
            FilledButton.icon(
              onPressed: () => _showNavigationDemo(context),
              icon: const Icon(Icons.near_me_outlined),
              label: const Text('Navigate to location'),
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Navigation is a demo interaction; no map app or directions are opened.',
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

  void _showPhotoPreview(BuildContext context) {
    final previewWidth = (MediaQuery.sizeOf(context).width * 0.72)
        .clamp(180.0, 360.0)
        .toDouble();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(task.photoCaption),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SignalPhotoPreview(
              faultType: task.faultType,
              photoCaption: task.photoCaption,
              width: previewWidth,
              height: 220,
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Sample photo preview only.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showNavigationDemo(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.navigation_outlined),
        title: const Text('Navigation preview'),
        content: Text(
          'Directions to ${task.junctionName}, ${task.locationLabel} are not '
          'connected in this demo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}

class _TaskDetailValue extends StatelessWidget {
  const _TaskDetailValue({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colors.primary),
        const SizedBox(width: AppSpacing.small),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(value, style: theme.textTheme.bodyLarge),
            ],
          ),
        ),
      ],
    );
  }
}
