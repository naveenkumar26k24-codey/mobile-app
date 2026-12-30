import 'package:flutter/material.dart';

import '../models/maintenance_task.dart';
import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';
import '../widgets/signal_photo_preview.dart';

enum RepairProgressStatus {
  assigned('Assigned'),
  inProgress('In Progress'),
  resolved('Resolved');

  const RepairProgressStatus(this.label);

  final String label;
}

class RepairProgressUpdateScreen extends StatefulWidget {
  const RepairProgressUpdateScreen({
    super.key,
    required this.task,
  });

  final MaintenanceTask task;

  @override
  State<RepairProgressUpdateScreen> createState() =>
      _RepairProgressUpdateScreenState();
}

class _RepairProgressUpdateScreenState
    extends State<RepairProgressUpdateScreen> {
  final _notesController = TextEditingController();
  late RepairProgressStatus _status;

  @override
  void initState() {
    super.initState();
    _status = _statusForTask(widget.task);
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final photoCaption =
        'Sample after-repair photo for ${widget.task.junctionName}';

    return Scaffold(
      appBar: AppBar(title: const Text('Repair progress update')),
      body: PageFrame(
        maxWidth: 820,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              eyebrow: 'FIELD TASK · ${widget.task.taskId}',
              title: 'Update repair progress',
              subtitle: '${widget.task.reportId} · ${widget.task.junctionName}',
            ),
            const SizedBox(height: AppSpacing.large),
            Card(
              color: colors.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.standard),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: colors.onPrimaryContainer,
                    ),
                    const SizedBox(width: AppSpacing.small),
                    Expanded(
                      child: Text(
                        'Changes on this screen are a local preview and will '
                        'not update the task record.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Repair status', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.small),
                    Text(
                      'Choose the current repair stage.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Wrap(
                      key: const ValueKey('repair-progress-status'),
                      spacing: AppSpacing.small,
                      runSpacing: AppSpacing.small,
                      children: [
                        for (final status in RepairProgressStatus.values)
                          ChoiceChip(
                            label: Text(status.label),
                            selected: _status == status,
                            onSelected: (_) => setState(() => _status = status),
                          ),
                      ],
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
                    Text('Repair notes', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.small),
                    TextField(
                      key: const ValueKey('repair-progress-notes'),
                      controller: _notesController,
                      minLines: 3,
                      maxLines: 6,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        hintText: 'Add work completed, checks, or follow-up notes',
                        alignLabelWithHint: true,
                        prefixIcon: Icon(Icons.notes_rounded),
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
                      'After-repair photo preview',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      'Sample preview only; photo capture and upload are not connected.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: AspectRatio(
                          aspectRatio: 16 / 10,
                          child: LayoutBuilder(
                            builder: (context, constraints) =>
                                SignalPhotoPreview(
                              faultType: widget.task.faultType,
                              photoCaption: photoCaption,
                              width: constraints.maxWidth,
                              height: constraints.maxHeight,
                              onTap: () => _showPhotoPreview(photoCaption),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () => _showPhotoPreview(photoCaption),
                        icon: const Icon(Icons.open_in_full_rounded),
                        label: const Text('Preview photo'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            FilledButton.icon(
              onPressed: _confirmUpdate,
              icon: Icon(
                _status == RepairProgressStatus.resolved
                    ? Icons.task_alt_rounded
                    : Icons.save_outlined,
              ),
              label: Text(
                _status == RepairProgressStatus.resolved
                    ? 'Complete repair'
                    : 'Confirm status update',
              ),
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Demo only: status and notes are not saved.',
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

  Future<void> _confirmUpdate() async {
    FocusScope.of(context).unfocus();
    final notes = _notesController.text.trim();
    final isResolved = _status == RepairProgressStatus.resolved;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        icon: Icon(
          isResolved ? Icons.task_alt_rounded : Icons.sync_rounded,
        ),
        title: Text(
          isResolved ? 'Confirm repair completion?' : 'Confirm progress update?',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Set ${widget.task.reportId} to ${_status.label}? '
              'This is a demo action; no task data will be saved.',
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              notes.isEmpty ? 'No repair notes added.' : 'Repair notes: $notes',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'A sample after-repair photo preview is included.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(isResolved ? 'Confirm completion' : 'Confirm update'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Demo repair update confirmed; no changes were saved.'),
        ),
      );
  }

  void _showPhotoPreview(String photoCaption) {
    final previewWidth = (MediaQuery.sizeOf(context).width * 0.72)
        .clamp(180.0, 360.0)
        .toDouble();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(photoCaption),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SignalPhotoPreview(
              faultType: widget.task.faultType,
              photoCaption: photoCaption,
              width: previewWidth,
              height: 220,
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Sample after-repair photo preview only.',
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
}

RepairProgressStatus _statusForTask(MaintenanceTask task) {
  return switch (task.status) {
    MaintenanceTaskStatus.assigned => RepairProgressStatus.assigned,
    MaintenanceTaskStatus.pendingRepair => RepairProgressStatus.assigned,
    MaintenanceTaskStatus.ongoing => RepairProgressStatus.inProgress,
    MaintenanceTaskStatus.completed => RepairProgressStatus.resolved,
  };
}
