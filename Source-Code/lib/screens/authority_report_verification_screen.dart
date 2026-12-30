import 'package:flutter/material.dart';

import '../models/authority_report.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../widgets/authority_report_image_preview.dart';
import '../widgets/page_frame.dart';

class AuthorityReportVerificationScreen extends StatefulWidget {
  const AuthorityReportVerificationScreen({
    super.key,
    required this.report,
  });

  final AuthorityReport report;

  @override
  State<AuthorityReportVerificationScreen> createState() =>
      _AuthorityReportVerificationScreenState();
}

class _AuthorityReportVerificationScreenState
    extends State<AuthorityReportVerificationScreen> {
  final _remarksController = TextEditingController();

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  Future<void> _confirmDecision(_ReviewDecision decision) async {
    FocusScope.of(context).unfocus();
    final remarks = _remarksController.text.trim();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: Icon(
          decision == _ReviewDecision.verify
              ? Icons.verified_outlined
              : Icons.report_gmailerrorred_outlined,
        ),
        title: Text(
          decision == _ReviewDecision.verify
              ? 'Verify this report?'
              : 'Reject this report?',
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Confirm ${decision.label.toLowerCase()} for ${widget.report.reportId}? '
              'This is a demo action; no report status will be saved.',
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              remarks.isEmpty ? 'No remarks entered.' : 'Remarks: $remarks',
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
            child: Text('Confirm ${decision.confirmationText}'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.info_outline_rounded),
        title: Text('Demo ${decision.confirmationText} complete'),
        content: Text(
          '${widget.report.reportId} was ${decision.resultText} in this preview. '
          'The report and remarks remain unchanged.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Back to reports'),
          ),
        ],
      ),
    );

    if (mounted) Navigator.of(context).pop();
  }

  void _showImagePreview() {
    final previewWidth = (MediaQuery.sizeOf(context).width * 0.72)
        .clamp(180.0, 360.0)
        .toDouble();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.report.photoCaption),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AuthorityReportImagePreview(
              report: widget.report,
              width: previewWidth,
              height: 220,
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              'Sample image preview only.',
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final report = widget.report;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify report'),
      ),
      body: PageFrame(
        maxWidth: 880,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SectionHeader(
              eyebrow: 'TRAFFIC AUTHORITY REVIEW',
              title: report.reportId,
              subtitle: 'Review the citizen submission before taking action.',
              trailing: _StatusBadge(status: report.status),
            ),
            const SizedBox(height: AppSpacing.large),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.large),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline_rounded,
                          color: colors.secondary,
                        ),
                        const SizedBox(width: AppSpacing.small),
                        Expanded(
                          child: Text(
                            'Submitted by ${report.reporterName}',
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                        Text(
                          report.dateLabel,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    Text('Citizen photo', style: theme.textTheme.titleMedium),
                    const SizedBox(height: AppSpacing.small),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: AspectRatio(
                          aspectRatio: 16 / 10,
                          child: LayoutBuilder(
                            builder: (context, constraints) =>
                                AuthorityReportImagePreview(
                              report: report,
                              width: constraints.maxWidth,
                              height: constraints.maxHeight,
                              onTap: _showImagePreview,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.large),
                    Text(
                      'Junction and location',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.small),
                    _ReviewDetailRow(
                      icon: Icons.traffic_rounded,
                      label: 'Junction',
                      value: report.junctionName,
                    ),
                    const SizedBox(height: AppSpacing.small),
                    _ReviewDetailRow(
                      icon: Icons.location_on_outlined,
                      label: 'Location',
                      value: report.locationLabel,
                    ),
                    const SizedBox(height: AppSpacing.medium),
                    const Divider(height: 1),
                    const SizedBox(height: AppSpacing.medium),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Signal ID',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        Text(
                          report.signalId,
                          style: theme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.small),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Fault type',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                        Text(
                          report.faultType,
                          style: theme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.large),
                    Text(
                      'Citizen description',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      report.description,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.large),
                    Text(
                      'Authority remarks',
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      report.remarks,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            TextField(
              key: const ValueKey('authority-review-remarks'),
              controller: _remarksController,
              minLines: 3,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Review remarks',
                hintText: 'Add notes for this verification decision (optional)',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes_rounded),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _confirmDecision(_ReviewDecision.reject),
                    icon: const Icon(Icons.close_rounded),
                    label: const Text('Reject'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colors.error,
                      side: BorderSide(color: colors.error),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => _confirmDecision(_ReviewDecision.verify),
                    icon: const Icon(Icons.check_rounded),
                    label: const Text('Verify'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            Text(
              'Demo only: decisions and remarks are not saved.',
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
}

class _ReviewDetailRow extends StatelessWidget {
  const _ReviewDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: colors.secondary),
        const SizedBox(width: AppSpacing.small),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(value, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final AuthorityReportStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final color = switch (status) {
      AuthorityReportStatus.pending => Theme.of(context).brightness ==
              Brightness.dark
          ? colors.tertiary
          : AppColors.amber,
      AuthorityReportStatus.verified => colors.secondary,
      AuthorityReportStatus.assigned => colors.primary,
      AuthorityReportStatus.resolved => AppColors.successFor(Theme.of(context)),
    };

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

enum _ReviewDecision {
  verify('Verify', 'verified', 'verification'),
  reject('Reject', 'rejected', 'rejection');

  const _ReviewDecision(this.label, this.resultText, this.confirmationText);

  final String label;
  final String resultText;
  final String confirmationText;
}
