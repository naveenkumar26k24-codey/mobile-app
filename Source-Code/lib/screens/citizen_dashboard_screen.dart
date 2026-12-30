import 'package:flutter/material.dart';

import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../widgets/page_frame.dart';

class CitizenDashboardScreen extends StatelessWidget {
  const CitizenDashboardScreen({
    super.key,
    required this.onReportTrafficSignal,
    required this.onTrackReport,
    required this.onSeeAllReports,
    required this.onShowNotifications,
  });

  final VoidCallback onReportTrafficSignal;
  final VoidCallback onTrackReport;
  final VoidCallback onSeeAllReports;
  final VoidCallback onShowNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return PageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CITIZEN DASHBOARD',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colors.secondary,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      'Good morning, Alex',
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.xSmall),
                    Text(
                      'Together, we make every intersection safer.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.small),
              IconButton.filledTonal(
                tooltip: 'Notifications',
                onPressed: onShowNotifications,
                icon: const Icon(Icons.notifications_none_rounded),
              ),
              const SizedBox(width: AppSpacing.small),
              CircleAvatar(
                radius: 22,
                backgroundColor: colors.primaryContainer,
                child: Text(
                  'A',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.large),
          const _SafetyStatusBanner(),
          const SizedBox(height: AppSpacing.large),
          _ReportSignalCard(onPressed: onReportTrafficSignal),
          const SizedBox(height: AppSpacing.xLarge),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Your reports', style: theme.textTheme.titleLarge),
              TextButton(
                onPressed: onSeeAllReports,
                child: const Text('View all'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.small),
          const Row(
            children: [
              Expanded(
                child: _ReportMetricCard(
                  icon: Icons.pending_actions_rounded,
                  value: '1',
                  label: 'In progress',
                  color: AppColors.amber,
                ),
              ),
              SizedBox(width: AppSpacing.medium),
              Expanded(
                child: _ReportMetricCard(
                  icon: Icons.task_alt_rounded,
                  value: '5',
                  label: 'Resolved',
                  color: AppColors.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xLarge),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Track a report', style: theme.textTheme.titleLarge),
              TextButton(
                onPressed: onTrackReport,
                child: const Text('Track Report'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.small),
          _TrackedReportCard(onPressed: onTrackReport),
          const SizedBox(height: AppSpacing.xLarge),
          Text('Latest update', style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.small),
          const _LatestUpdateCard(),
        ],
      ),
    );
  }
}

class CitizenReportsScreen extends StatelessWidget {
  const CitizenReportsScreen({super.key, required this.onTrackReport});

  final VoidCallback onTrackReport;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'YOUR CONTRIBUTION',
            title: 'My reports',
            subtitle: 'Follow the progress of the issues you have shared.',
          ),
          const SizedBox(height: AppSpacing.large),
          _TrackedReportCard(onPressed: onTrackReport),
          const SizedBox(height: AppSpacing.medium),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.standard),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.task_alt_rounded,
                    color: AppColors.successFor(theme),
                  ),
                  const SizedBox(width: AppSpacing.standard),
                  const Expanded(
                    child: _ReportDetails(
                      reportId: 'SS-2041',
                      title: 'Signal timing issue',
                      location: 'Oak Street & 8th Avenue',
                      status: 'Resolved',
                      updated: 'Resolved yesterday',
                      isResolved: true,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            'Sample reports shown for preview only.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class CitizenNotificationsScreen extends StatelessWidget {
  const CitizenNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'STAY INFORMED',
            title: 'Notifications',
            subtitle: 'Updates about the traffic-signal reports you follow.',
          ),
          const SizedBox(height: AppSpacing.large),
          const _NotificationCard(
            icon: Icons.engineering_rounded,
            title: 'A team is on the way',
            message:
                'A maintenance team has been assigned to your Main St report.',
            time: '20 minutes ago',
            isNew: true,
          ),
          const SizedBox(height: AppSpacing.medium),
          const _NotificationCard(
            icon: Icons.task_alt_rounded,
            title: 'Issue marked resolved',
            message:
                'The signal timing issue at Oak Street & 8th Avenue is resolved.',
            time: 'Yesterday',
          ),
          const SizedBox(height: AppSpacing.medium),
          const _NotificationCard(
            icon: Icons.campaign_outlined,
            title: 'Thanks for helping your community',
            message:
                'Your reports help local teams prioritize safer intersections.',
            time: 'Monday',
          ),
        ],
      ),
    );
  }
}

class CitizenProfileScreen extends StatelessWidget {
  const CitizenProfileScreen({
    super.key,
    required this.onOpenSettings,
  });

  final VoidCallback onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return PageFrame(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'YOUR ACCOUNT',
            title: 'Profile',
            subtitle: 'Manage your SignalSync profile and preferences.',
          ),
          const SizedBox(height: AppSpacing.large),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: colors.primaryContainer,
                    child: Text(
                      'A',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.standard),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Alex Morgan', style: theme.textTheme.titleLarge),
                        const SizedBox(height: AppSpacing.xSmall),
                        Text(
                          'alex.morgan@example.org',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.small),
                        const _StatusPill(
                          label: 'Citizen account · Demo',
                          icon: Icons.verified_user_outlined,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.tune_rounded),
                  title: const Text('App preferences'),
                  subtitle: const Text('Theme and notification settings'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: onOpenSettings,
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                const ListTile(
                  leading: Icon(Icons.shield_outlined),
                  title: Text('Privacy & safety'),
                  subtitle: Text('Your information stays on this device'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.standard),
          Text(
            'Profile details are sample content in this frontend preview.',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _SafetyStatusBanner extends StatelessWidget {
  const _SafetyStatusBanner();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.standard,
        vertical: AppSpacing.medium,
      ),
      decoration: BoxDecoration(
        color: colors.secondaryContainer,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            Icons.health_and_safety_rounded,
            color: colors.onSecondaryContainer,
          ),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(
              'Community safety network is active',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: colors.onSecondaryContainer,
                  ),
            ),
          ),
          Icon(Icons.check_circle_rounded, color: colors.onSecondaryContainer),
        ],
      ),
    );
  }
}

class _ReportSignalCard extends StatelessWidget {
  const _ReportSignalCard({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -14,
            top: -20,
            child: Icon(
              Icons.traffic_rounded,
              size: 150,
              color: Colors.white.withValues(alpha: 0.10),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.large),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.campaign_rounded,
                  color: Colors.white,
                  size: 30,
                ),
                const SizedBox(height: AppSpacing.medium),
                Text(
                  'See a signal that needs attention?',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: AppSpacing.small),
                Text(
                  'Let your community know so the right team can take a look.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.88),
                  ),
                ),
                const SizedBox(height: AppSpacing.large),
                FilledButton.icon(
                  onPressed: onPressed,
                  icon: const Icon(Icons.add_road_rounded),
                  label: const Text('Report Traffic Signal'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: theme.colorScheme.primary,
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

class _ReportMetricCard extends StatelessWidget {
  const _ReportMetricCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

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
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withValues(alpha: 0.12),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: AppSpacing.small),
                Text(value, style: theme.textTheme.titleLarge),
              ],
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackedReportCard extends StatelessWidget {
  const _TrackedReportCard({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.standard),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _ReportDetails(
                      reportId: 'SS-2048',
                      title: 'Signal not changing',
                      location: 'Main Street & 4th Avenue',
                      status: 'Team assigned',
                      updated: 'Updated 20 min ago',
                    ),
                  ),
                  const SizedBox(width: AppSpacing.small),
                  Icon(Icons.chevron_right_rounded, color: colors.primary),
                ],
              ),
              const SizedBox(height: AppSpacing.standard),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: const LinearProgressIndicator(
                  value: 0.68,
                  minHeight: 7,
                ),
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                'In review  ·  Maintenance team assigned',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportDetails extends StatelessWidget {
  const _ReportDetails({
    required this.reportId,
    required this.title,
    required this.location,
    required this.status,
    required this.updated,
    this.isResolved = false,
  });

  final String reportId;
  final String title;
  final String location;
  final String status;
  final String updated;
  final bool isResolved;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              reportId,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            _StatusPill(
              label: status,
              icon: isResolved
                  ? Icons.check_circle_outline_rounded
                  : Icons.engineering_rounded,
              isResolved: isResolved,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.small),
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.xSmall),
        Text(
          location,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppSpacing.xSmall),
        Text(
          updated,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({
    required this.label,
    required this.icon,
    this.isResolved = false,
  });

  final String label;
  final IconData icon;
  final bool isResolved;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final foreground =
        isResolved ? AppColors.successFor(Theme.of(context)) : colors.primary;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.small,
        vertical: AppSpacing.xSmall,
      ),
      decoration: BoxDecoration(
        color: foreground.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: foreground),
          const SizedBox(width: AppSpacing.xSmall),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _LatestUpdateCard extends StatelessWidget {
  const _LatestUpdateCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colors.tertiaryContainer,
          child: Icon(
            Icons.engineering_rounded,
            color: colors.onTertiaryContainer,
          ),
        ),
        title: const Text('Maintenance team assigned'),
        subtitle: const Text('Report SS-2048 · 20 minutes ago'),
        trailing: Icon(Icons.chevron_right_rounded, color: colors.primary),
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
    this.isNew = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final String time;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.standard),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: colors.secondaryContainer,
              child: Icon(icon, color: colors.onSecondaryContainer),
            ),
            const SizedBox(width: AppSpacing.standard),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(title, style: theme.textTheme.titleMedium),
                      ),
                      if (isNew)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: colors.secondary,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    time,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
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
