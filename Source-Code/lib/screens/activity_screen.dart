import 'package:flutter/material.dart';

import '../models/mock_data.dart';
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
          const SizedBox(height: 24),
          for (var i = 0; i < MockData.activities.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            _TimelineEntry(item: MockData.activities[i]),
          ],
        ],
      ),
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: colors.secondaryContainer,
          child: Icon(item.icon, color: colors.onSecondaryContainer),
        ),
        title: Text(item.title),
        subtitle: Text('${item.detail}\n${item.fullTime}'),
        isThreeLine: true,
      ),
    );
  }
}
