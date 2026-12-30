import 'package:flutter/material.dart';

import '../dummy_data/signal_sync_data.dart';
import '../models/traffic_signal_report.dart';
import '../utils/responsive.dart';
import 'citizen_dashboard_screen.dart';

class SignalSyncShell extends StatefulWidget {
  const SignalSyncShell({
    super.key,
    required this.onOpenSettings,
    required this.onReportTrafficSignal,
  });

  final VoidCallback onOpenSettings;
  final VoidCallback onReportTrafficSignal;

  @override
  State<SignalSyncShell> createState() => _SignalSyncShellState();
}

class _SignalSyncShellState extends State<SignalSyncShell> {
  int _selectedIndex = 0;

  static const _destinations = <NavigationDestination>[
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.assignment_outlined),
      selectedIcon: Icon(Icons.assignment_rounded),
      label: 'My Reports',
    ),
    NavigationDestination(
      icon: Icon(Icons.notifications_none_rounded),
      selectedIcon: Icon(Icons.notifications_rounded),
      label: 'Notifications',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline_rounded),
      selectedIcon: Icon(Icons.person_rounded),
      label: 'Profile',
    ),
  ];

  void _selectPage(int index) {
    setState(() => _selectedIndex = index);
  }

  void _showTrackingPreview() {
    _showReportPreview(SignalSyncData.trafficSignalReports.first);
  }

  void _showReportPreview(TrafficSignalReport report) {
    final isAssigned = report.status == SignalReportStatus.teamAssigned;

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.track_changes_rounded),
        title: Text('Report ${report.reportId}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${report.faultType} · ${report.junctionName}'),
            const SizedBox(height: 16),
            const ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.check_circle_rounded),
              title: Text('Report received'),
              subtitle: Text('Sample update'),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.engineering_rounded),
              title: Text(report.status.label),
              subtitle: Text(report.dateLabel),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.radio_button_unchecked_rounded),
              title: Text(
                isAssigned ? 'Repair in progress' : 'Status update',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      CitizenDashboardScreen(
        onReportTrafficSignal: widget.onReportTrafficSignal,
        onTrackReport: _showTrackingPreview,
        onSeeAllReports: () => _selectPage(1),
        onShowNotifications: () => _selectPage(2),
      ),
      CitizenReportsScreen(onOpenReport: _showReportPreview),
      const CitizenNotificationsScreen(),
      CitizenProfileScreen(onOpenSettings: widget.onOpenSettings),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = Responsive.sizeClassForWidth(constraints.maxWidth);
        final useRail = sizeClass != ScreenSizeClass.compact;
        final isExpanded = sizeClass == ScreenSizeClass.expanded;

        return Scaffold(
          body: SafeArea(
            child: Row(
              children: [
                if (useRail) ...[
                  NavigationRail(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _selectPage,
                    extended: isExpanded,
                    labelType: isExpanded
                        ? NavigationRailLabelType.none
                        : NavigationRailLabelType.all,
                    leading: Padding(
                      padding: const EdgeInsets.only(top: 8, bottom: 20),
                      child: Icon(
                        Icons.health_and_safety_rounded,
                        color: Theme.of(context).colorScheme.primary,
                        size: 30,
                      ),
                    ),
                    destinations: _destinations
                        .map(
                          (destination) => NavigationRailDestination(
                            icon: destination.icon,
                            selectedIcon: destination.selectedIcon,
                            label: Text(destination.label),
                          ),
                        )
                        .toList(),
                  ),
                  const VerticalDivider(width: 1, thickness: 1),
                ],
                Expanded(
                  child: IndexedStack(
                    index: _selectedIndex,
                    children: pages,
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: _selectPage,
                  destinations: _destinations,
                ),
        );
      },
    );
  }
}
