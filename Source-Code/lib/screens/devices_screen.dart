import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../themes/app_spacing.dart';
import '../utils/responsive.dart';
import '../widgets/device_list_tile.dart';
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
              const SizedBox(height: AppSpacing.large),
              if (columns == 1)
                Column(
                  children: [
                    for (var i = 0; i < SignalSyncData.devices.length; i++) ...[
                      if (i > 0) const SizedBox(height: AppSpacing.medium),
                      DeviceListTile(device: SignalSyncData.devices[i]),
                    ],
                  ],
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: SignalSyncData.devices.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: AppSpacing.medium,
                    mainAxisSpacing: AppSpacing.medium,
                    mainAxisExtent: 92,
                  ),
                  itemBuilder: (context, index) =>
                      DeviceListTile(device: SignalSyncData.devices[index]),
                ),
            ],
          ),
        );
      },
    );
  }
}
