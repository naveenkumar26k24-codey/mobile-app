import 'package:flutter/material.dart';

import '../models/device_info.dart';
import '../themes/app_colors.dart';
import '../themes/app_spacing.dart';

class DeviceListTile extends StatelessWidget {
  const DeviceListTile({super.key, required this.device});

  final DeviceInfo device;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final success = AppColors.successFor(theme);
    final icon = switch (device.kind) {
      DeviceKind.phone => Icons.phone_android_rounded,
      DeviceKind.laptop => Icons.laptop_mac_rounded,
      DeviceKind.tablet => Icons.tablet_android_rounded,
      DeviceKind.desktop => Icons.desktop_windows_rounded,
    };

    return Card(
      child: Center(
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.standard,
            vertical: AppSpacing.small,
          ),
          leading: Icon(icon, size: 26, color: theme.colorScheme.primary),
          title: Text(device.name),
          subtitle: Text(device.detail),
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: success,
                size: 20,
              ),
              const SizedBox(height: AppSpacing.xSmall),
              Text(device.status, style: theme.textTheme.labelSmall),
            ],
          ),
        ),
      ),
    );
  }
}
