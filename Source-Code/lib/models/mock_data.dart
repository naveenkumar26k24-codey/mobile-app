import 'package:flutter/material.dart';

class DeviceInfo {
  const DeviceInfo({
    required this.icon,
    required this.name,
    required this.detail,
    required this.status,
  });

  final IconData icon;
  final String name;
  final String detail;
  final String status;
}

class ActivityItem {
  const ActivityItem({
    required this.icon,
    required this.title,
    required this.detail,
    required this.shortTime,
    required this.fullTime,
  });

  final IconData icon;
  final String title;
  final String detail;
  final String shortTime;
  final String fullTime;
}

abstract final class MockData {
  static const devices = <DeviceInfo>[
    DeviceInfo(
      icon: Icons.phone_android_rounded,
      name: 'Alex’s phone',
      detail: 'Synced just now · Android',
      status: 'Up to date',
    ),
    DeviceInfo(
      icon: Icons.laptop_mac_rounded,
      name: 'Work laptop',
      detail: 'Synced 2 minutes ago · Windows',
      status: 'Up to date',
    ),
    DeviceInfo(
      icon: Icons.tablet_android_rounded,
      name: 'Living room tablet',
      detail: 'Synced 18 minutes ago · Android',
      status: 'Up to date',
    ),
    DeviceInfo(
      icon: Icons.desktop_windows_rounded,
      name: 'Home desktop',
      detail: 'Synced 1 hour ago · Windows',
      status: 'Up to date',
    ),
  ];

  static const activities = <ActivityItem>[
    ActivityItem(
      icon: Icons.photo_library_outlined,
      title: 'Photos synced',
      detail: 'Phone · 24 items',
      shortTime: '2m ago',
      fullTime: 'Today · 9:42 AM',
    ),
    ActivityItem(
      icon: Icons.folder_open_outlined,
      title: 'Project files updated',
      detail: 'Laptop · 3 files',
      shortTime: '18m ago',
      fullTime: 'Today · 9:26 AM',
    ),
    ActivityItem(
      icon: Icons.backup_outlined,
      title: 'Daily backup complete',
      detail: 'Cloud drive · 1.2 GB',
      shortTime: 'Yesterday',
      fullTime: 'Yesterday · 8:00 PM',
    ),
    ActivityItem(
      icon: Icons.devices_outlined,
      title: 'New device connected',
      detail: 'Living room tablet joined your devices',
      shortTime: 'Yesterday',
      fullTime: 'Yesterday · 3:14 PM',
    ),
  ];
}
