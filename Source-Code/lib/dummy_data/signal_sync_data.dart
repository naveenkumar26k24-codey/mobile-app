import '../models/activity_item.dart';
import '../models/device_info.dart';
import '../models/signal_location.dart';

abstract final class SignalSyncData {
  static const signalLocations = <SignalLocation>[
    SignalLocation(
      junctionName: 'Main Street & 4th Avenue',
      address: 'Springfield, IL',
      latitude: 39.78170,
      longitude: -89.65010,
    ),
    SignalLocation(
      junctionName: 'Oak Street & 8th Avenue',
      address: 'Springfield, IL',
      latitude: 39.78320,
      longitude: -89.64850,
    ),
  ];

  static const devices = <DeviceInfo>[
    DeviceInfo(
      kind: DeviceKind.phone,
      name: 'Alex’s phone',
      detail: 'Synced just now · Android',
      status: 'Up to date',
    ),
    DeviceInfo(
      kind: DeviceKind.laptop,
      name: 'Work laptop',
      detail: 'Synced 2 minutes ago · Windows',
      status: 'Up to date',
    ),
    DeviceInfo(
      kind: DeviceKind.tablet,
      name: 'Living room tablet',
      detail: 'Synced 18 minutes ago · Android',
      status: 'Up to date',
    ),
    DeviceInfo(
      kind: DeviceKind.desktop,
      name: 'Home desktop',
      detail: 'Synced 1 hour ago · Windows',
      status: 'Up to date',
    ),
  ];

  static const activities = <ActivityItem>[
    ActivityItem(
      kind: ActivityKind.photos,
      title: 'Photos synced',
      detail: 'Phone · 24 items',
      shortTime: '2m ago',
      fullTime: 'Today · 9:42 AM',
    ),
    ActivityItem(
      kind: ActivityKind.files,
      title: 'Project files updated',
      detail: 'Laptop · 3 files',
      shortTime: '18m ago',
      fullTime: 'Today · 9:26 AM',
    ),
    ActivityItem(
      kind: ActivityKind.backup,
      title: 'Daily backup complete',
      detail: 'Cloud drive · 1.2 GB',
      shortTime: 'Yesterday',
      fullTime: 'Yesterday · 8:00 PM',
    ),
    ActivityItem(
      kind: ActivityKind.device,
      title: 'New device connected',
      detail: 'Living room tablet joined your devices',
      shortTime: 'Yesterday',
      fullTime: 'Yesterday · 3:14 PM',
    ),
  ];
}
