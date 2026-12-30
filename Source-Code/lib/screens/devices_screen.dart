import 'package:flutter/material.dart';

import '../models/mock_data.dart';
import '../utils/responsive.dart';
import '../widgets/page_frame.dart';

class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = Responsive.gridColumns(constraints.maxWidth);

        return PageFrame(
          maxWidth: 960,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                eyebrow: 'CONNECTED',
                title: 'Your devices',
                subtitle: 'Your SignalSync devices, all in one place.',
              ),
              const SizedBox(height: 24),
              if (columns == 1)
                Column(
                  children: [
                    for (var i = 0; i < MockData.devices.length; i++) ...[
                      if (i > 0) const SizedBox(height: 12),
                      _DeviceTile(device: MockData.devices[i]),
                    ],
                  ],
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: MockData.devices.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    mainAxisExtent: 92,
                  ),
                  itemBuilder: (context, index) =>
                      _DeviceTile(device: MockData.devices[index]),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _DeviceTile extends StatelessWidget {
  const _DeviceTile({required this.device});

  final DeviceInfo device;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Center(
        child: ListTile(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          leading: Icon(
            device.icon,
            size: 26,
            color: theme.colorScheme.primary,
          ),
          title: Text(device.name),
          subtitle: Text(device.detail),
          trailing: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_rounded,
                color: Color(0xFF16876B),
                size: 20,
              ),
              const SizedBox(height: 4),
              Text(device.status, style: theme.textTheme.labelSmall),
            ],
          ),
        ),
      ),
    );
  }
}
