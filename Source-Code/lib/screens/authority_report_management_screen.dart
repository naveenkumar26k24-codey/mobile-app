import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../models/authority_report.dart';
import '../routes/app_routes.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../widgets/authority_report_image_preview.dart';
import '../widgets/page_frame.dart';

class AuthorityReportManagementScreen extends StatefulWidget {
  const AuthorityReportManagementScreen({super.key});

  @override
  State<AuthorityReportManagementScreen> createState() =>
      _AuthorityReportManagementScreenState();
}

class _AuthorityReportManagementScreenState
    extends State<AuthorityReportManagementScreen> {
  static const _allFaultTypes = 'All fault types';

  final _searchController = TextEditingController();
  AuthorityReportStatus? _statusFilter;
  String _faultTypeFilter = _allFaultTypes;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    _searchController.clear();
    setState(() {
      _statusFilter = null;
      _faultTypeFilter = _allFaultTypes;
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
  }

  void _openVerification(AuthorityReport report) {
    Navigator.of(context).pushNamed(
      AppRoutes.authorityReportVerification,
      arguments: report,
    );
  }

  void _showImagePreview(AuthorityReport report) {
    final previewWidth = (MediaQuery.sizeOf(context).width * 0.72)
        .clamp(180.0, 360.0)
        .toDouble();

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(report.photoCaption),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AuthorityReportImagePreview(
              report: report,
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
    final faultTypes = <String>{
      _allFaultTypes,
      ...SignalSyncData.authorityReports.map((report) => report.faultType),
    }.toList();
    final query = _searchController.text.trim().toLowerCase();
    final reports = SignalSyncData.authorityReports.where((report) {
      final matchesStatus =
          _statusFilter == null || report.status == _statusFilter;
      final matchesFault = _faultTypeFilter == _allFaultTypes ||
          report.faultType == _faultTypeFilter;
      final searchableValues = [
        report.reportId,
        report.signalId,
        report.junctionName,
        report.locationLabel,
        report.faultType,
        report.reporterName,
        report.description,
        report.status.label,
        report.dateLabel,
        report.remarks,
      ];
      final matchesSearch = query.isEmpty ||
          searchableValues.any((value) => value.toLowerCase().contains(query));

      return matchesStatus && matchesFault && matchesSearch;
    }).toList();
    final countLabel = reports.length == 1 ? 'report' : 'reports';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report management'),
      ),
      body: PageFrame(
        maxWidth: 1000,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SectionHeader(
              eyebrow: 'TRAFFIC AUTHORITY',
              title: 'Submitted reports',
              subtitle:
                  'Search, filter, and review community traffic-signal reports.',
            ),
            const SizedBox(height: AppSpacing.large),
            TextField(
              key: const ValueKey('authority-report-search'),
              controller: _searchController,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: 'Search reports',
                hintText: 'Report ID, signal, junction, reporter, or status',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: _clearSearch,
                        icon: const Icon(Icons.close_rounded),
                      ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text('Status', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.small),
            SizedBox(
              height: 48,
              child: SingleChildScrollView(
                key: const ValueKey('authority-report-status-filters'),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _StatusFilterChip(
                      label: 'All statuses',
                      selected: _statusFilter == null,
                      onSelected: () => setState(() => _statusFilter = null),
                    ),
                    for (final status in AuthorityReportStatus.values)
                      _StatusFilterChip(
                        label: status.label,
                        selected: _statusFilter == status,
                        onSelected: () =>
                            setState(() => _statusFilter = status),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            DropdownButtonFormField<String>(
              key: const ValueKey('authority-report-fault-filter'),
              value: _faultTypeFilter,
              decoration: const InputDecoration(
                labelText: 'Fault type',
                prefixIcon: Icon(Icons.filter_list_rounded),
              ),
              items: [
                for (final faultType in faultTypes)
                  DropdownMenuItem(
                    value: faultType,
                    child: Text(faultType),
                  ),
              ],
              onChanged: (faultType) {
                if (faultType != null) {
                  setState(() => _faultTypeFilter = faultType);
                }
              },
            ),
            const SizedBox(height: AppSpacing.large),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${reports.length} $countLabel',
                  style: theme.textTheme.labelLarge,
                ),
                Text(
                  'Sample reports',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.small),
            if (reports.isEmpty)
              _NoReportsFound(onClear: _clearFilters)
            else
              for (final report in reports) ...[
                _AuthorityReportCard(
                  report: report,
                  onPreviewImage: () => _showImagePreview(report),
                  onVerify: () => _openVerification(report),
                ),
                const SizedBox(height: AppSpacing.small),
              ],
            const SizedBox(height: AppSpacing.small),
            Text(
              'Report records and image previews are local demo content.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusFilterChip extends StatelessWidget {
  const _StatusFilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: AppSpacing.small),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}

class _AuthorityReportCard extends StatelessWidget {
  const _AuthorityReportCard({
    required this.report,
    required this.onPreviewImage,
    required this.onVerify,
  });

  final AuthorityReport report;
  final VoidCallback onPreviewImage;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = _statusColor(report.status, theme);

    return Card(
      child: ExpansionTile(
        key: PageStorageKey<String>(report.reportId),
        leading: AuthorityReportImagePreview(
          report: report,
          width: 54,
          height: 54,
          onTap: onPreviewImage,
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                report.reportId,
                style: theme.textTheme.titleSmall,
              ),
            ),
            _ReportStatusBadge(
              status: report.status,
              color: statusColor,
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xSmall),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${report.faultType} · ${report.junctionName}',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(
                report.dateLabel,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(
          AppSpacing.standard,
          0,
          AppSpacing.standard,
          AppSpacing.standard,
        ),
        children: [
          _AuthorityReportDetails(
            report: report,
            onPreviewImage: onPreviewImage,
            onVerify: onVerify,
          ),
        ],
      ),
    );
  }
}

class _AuthorityReportDetails extends StatelessWidget {
  const _AuthorityReportDetails({
    required this.report,
    required this.onPreviewImage,
    required this.onVerify,
  });

  final AuthorityReport report;
  final VoidCallback onPreviewImage;
  final VoidCallback onVerify;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 640 ? 3 : 2;
        final gap = AppSpacing.small;
        final tileWidth =
            (constraints.maxWidth - gap * (columns - 1)) / columns;
        final details = <(String, String)>[
          ('Signal ID', report.signalId),
          ('Reported by', report.reporterName),
          ('Junction', report.junctionName),
          ('Location', report.locationLabel),
          ('Fault type', report.faultType),
          ('Submitted', report.dateLabel),
          ('Status', report.status.label),
        ];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Divider(color: colors.outlineVariant),
            const SizedBox(height: AppSpacing.small),
            AuthorityReportImagePreview(
              report: report,
              width: constraints.maxWidth,
              height: 172,
              onTap: onPreviewImage,
            ),
            const SizedBox(height: AppSpacing.medium),
            Text('Report details', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.small),
            Wrap(
              spacing: gap,
              runSpacing: gap,
              children: [
                for (final detail in details)
                  SizedBox(
                    width: tileWidth,
                    child: _ReportDetailField(
                      label: detail.$1,
                      value: detail.$2,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            Text('Issue description', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              report.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.medium),
            Text('Authority remarks', style: theme.textTheme.titleSmall),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              report.remarks,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            FilledButton.icon(
              onPressed: onVerify,
              icon: const Icon(Icons.fact_check_outlined),
              label: const Text('Verify or reject report'),
            ),
          ],
        );
      },
    );
  }
}

class _ReportDetailField extends StatelessWidget {
  const _ReportDetailField({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.small),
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
            Text(
              value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w600,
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

class _NoReportsFound extends StatelessWidget {
  const _NoReportsFound({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.large),
        child: Column(
          children: [
            Icon(Icons.search_off_rounded, color: colors.onSurfaceVariant),
            const SizedBox(height: AppSpacing.small),
            Text(
              'No reports match your filters',
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.xSmall),
            Text(
              'Try a different search or filter selection.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.small),
            TextButton(
              onPressed: onClear,
              child: const Text('Clear filters'),
            ),
          ],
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
