import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';
import '../utils/responsive.dart';
import '../widgets/activity_list_tile.dart';
import '../widgets/info_tip_card.dart';
import '../widgets/metric_card.dart';
import '../widgets/page_frame.dart';
import '../widgets/sync_status_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onSeeAllActivity,
  });

  final VoidCallback onSeeAllActivity;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide =
            Responsive.sizeClassForWidth(constraints.maxWidth) !=
                ScreenSizeClass.compact;

        return PageFrame(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                eyebrow: 'NETWORK STATUS',
                title: 'Good morning, Alex',
                subtitle: 'Here’s what’s happening across your devices.',
                trailing: CircleAvatar(
                  radius: 23,
                  backgroundColor: colors.primaryContainer,
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xLarge),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Expanded(flex: 6, child: SyncStatusCard()),
                    const SizedBox(width: AppSpacing.standard),
                    const Expanded(flex: 4, child: InfoTipCard()),
                  ],
                )
              else ...[
                const SyncStatusCard(),
                const SizedBox(height: AppSpacing.medium),
                const InfoTipCard(),
              ],
              const SizedBox(height: AppSpacing.large),
              Text('Your overview', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.medium),
              Row(
                children: [
                  Expanded(
                    child: MetricCard(
                      icon: Icons.devices_rounded,
                      value: '0${SignalSyncData.devices.length}',
                      label: 'Devices',
                      footnote: 'All connected',
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.medium),
                  Expanded(
                    child: MetricCard(
                      icon: Icons.bolt_rounded,
                      value: '98%',
                      label: 'Sync health',
                      footnote: 'Looking great',
                      color: AppColors.successFor(Theme.of(context)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xLarge),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent activity',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  TextButton(
                    onPressed: onSeeAllActivity,
                    child: const Text('See all'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xSmall),
              for (final item in SignalSyncData.activities.take(3))
                ActivityListTile(item: item),
            ],
          ),
        );
      },
    );
  }
}
