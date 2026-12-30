import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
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
              const SizedBox(height: 24),
              if (columns == 1)
                Column(
                  children: [
                    for (var i = 0; i < SignalSyncData.devices.length; i++) ...[
                      if (i > 0) const SizedBox(height: 12),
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
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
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
