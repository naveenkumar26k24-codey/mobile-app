import 'package:flutter/material.dart';

import '../models/activity_item.dart';
import '../themes/app_spacing.dart';

class ActivityListTile extends StatelessWidget {
  const ActivityListTile({
    super.key,
    required this.item,
    this.showFullTime = false,
  });

  final ActivityItem item;
  final bool showFullTime;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final icon = switch (item.kind) {
      ActivityKind.photos => Icons.photo_library_outlined,
      ActivityKind.files => Icons.folder_open_outlined,
      ActivityKind.backup => Icons.backup_outlined,
      ActivityKind.device => Icons.devices_outlined,
    };

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.xSmall),
      leading: CircleAvatar(
        backgroundColor: colors.secondaryContainer,
        child: Icon(icon, size: 20, color: colors.onSecondaryContainer),
      ),
      title: Text(item.title),
      subtitle: Text(
        showFullTime ? '${item.detail}\n${item.fullTime}' : item.detail,
      ),
      isThreeLine: showFullTime,
      trailing: showFullTime
          ? null
          : Text(
              item.shortTime,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
    );
  }
}
