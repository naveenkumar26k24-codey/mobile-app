import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../themes/app_spacing.dart';
import '../widgets/activity_list_tile.dart';
import '../widgets/page_frame.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageFrame(
      maxWidth: 960,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: 'YOUR TIMELINE',
            title: 'Recent activity',
            subtitle: 'A little history of what your devices have been up to.',
          ),
          const SizedBox(height: AppSpacing.large),
          for (var i = 0; i < SignalSyncData.activities.length; i++) ...[
            if (i > 0) const SizedBox(height: AppSpacing.medium),
            ActivityListTile(
              item: SignalSyncData.activities[i],
              showFullTime: true,
            ),
          ],
        ],
      ),
    );
  }
}
