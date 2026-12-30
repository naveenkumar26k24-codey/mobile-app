import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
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
                eyebrow: 'YOUR SPACE',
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
              const SizedBox(height: 28),
              if (isWide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Expanded(flex: 6, child: SyncStatusCard()),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: const InfoTipCard(),
                    ),
                  ],
                )
              else ...[
                const SyncStatusCard(),
                const SizedBox(height: 14),
                const InfoTipCard(),
              ],
              const SizedBox(height: 24),
              Text('Your overview', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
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
                  const SizedBox(width: 12),
                  const Expanded(
                    child: MetricCard(
                      icon: Icons.bolt_rounded,
                      value: '98%',
                      label: 'Sync health',
                      footnote: 'Looking great',
                      color: Color(0xFF16876B),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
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
              const SizedBox(height: 4),
              for (final item in SignalSyncData.activities.take(3))
                ActivityListTile(item: item),
            ],
          ),
        );
      },
    );
  }
}
