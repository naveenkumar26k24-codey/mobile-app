import '../models/activity_item.dart';
import '../models/authority_report.dart';
import '../models/device_info.dart';
import '../models/maintenance_task.dart';
import '../models/report_tracking_milestone.dart';
import '../models/signal_location.dart';
import '../models/traffic_signal_report.dart';

abstract final class SignalSyncData {
  static const maintenanceTasks = <MaintenanceTask>[
    MaintenanceTask(
      taskId: 'MT-2204',
      reportId: 'SS-3024',
      junctionName: 'Broadway & 7th Street',
      locationLabel: 'Springfield, IL',
      faultType: 'Signal not changing',
      dateLabel: 'Today · 10:10 AM',
      status: MaintenanceTaskStatus.assigned,
      priority: MaintenancePriority.high,
      technician: 'Field crew A',
      description: 'The eastbound signal is stuck on red during the morning peak.',
      photoCaption: 'Sample photo of the Broadway and 7th Street signal',
      authorityRemarks:
          'Report verified. Inspect the controller and detector loop first.',
      teamNotes: 'Inspect the controller cabinet and verify the detector loop.',
    ),
    MaintenanceTask(
      taskId: 'MT-2201',
      reportId: 'SS-3023',
      junctionName: 'Lake Road & 3rd Avenue',
      locationLabel: 'Springfield, IL',
      faultType: 'Damaged signal',
      dateLabel: 'Today · 9:48 AM',
      status: MaintenanceTaskStatus.assigned,
      priority: MaintenancePriority.medium,
      technician: 'Field crew A',
      description: 'A signal head is loose and rotated away from approaching traffic.',
      photoCaption: 'Sample photo of the loose Lake Road signal head',
      authorityRemarks:
          'Authority confirmed the signal head is turned away from traffic.',
      teamNotes: 'Bring the replacement mounting bracket.',
    ),
    MaintenanceTask(
      taskId: 'MT-2197',
      reportId: 'SS-3022',
      junctionName: 'Cedar Boulevard & 10th Street',
      locationLabel: 'Springfield, IL',
      faultType: 'Light is out',
      dateLabel: 'Today · 9:16 AM',
      status: MaintenanceTaskStatus.assigned,
      priority: MaintenancePriority.low,
      technician: 'Field crew B',
      description: 'The north-facing amber lamp appears intermittent.',
      photoCaption: 'Sample photo of the Cedar Boulevard signal lamp',
      authorityRemarks:
          'Please check the lamp connection and document the function test.',
      teamNotes: 'Check the lamp connection and replace if needed.',
    ),
    MaintenanceTask(
      taskId: 'MT-2193',
      reportId: 'SS-3020',
      junctionName: 'Oak Street & 8th Avenue',
      locationLabel: 'Springfield, IL',
      faultType: 'Incorrect timing',
      dateLabel: 'Today · 8:55 AM',
      status: MaintenanceTaskStatus.pendingRepair,
      priority: MaintenancePriority.high,
      technician: 'Field crew B',
      description: 'Pedestrian crossing time is shorter than the approved interval.',
      photoCaption: 'Sample photo of the Oak Street pedestrian signal',
      authorityRemarks:
          'Timing concern verified. Wait for the approved timing plan.',
      teamNotes: 'Awaiting the timing plan from the traffic authority.',
    ),
    MaintenanceTask(
      taskId: 'MT-2189',
      reportId: 'SS-3016',
      junctionName: 'Broadway & 3rd Street',
      locationLabel: 'Springfield, IL',
      faultType: 'Incorrect timing',
      dateLabel: 'Today · 8:30 AM',
      status: MaintenanceTaskStatus.pendingRepair,
      priority: MaintenancePriority.medium,
      technician: 'Field crew C',
      description: 'Green time is shorter than the adjacent traffic phase.',
      photoCaption: 'Sample photo of the Broadway intersection signal',
      authorityRemarks:
          'Authority confirmed a timing mismatch for technical review.',
      teamNotes: 'Schedule a controller timing adjustment.',
    ),
    MaintenanceTask(
      taskId: 'MT-2184',
      reportId: 'SS-3019',
      junctionName: 'River Road & Pine Street',
      locationLabel: 'Springfield, IL',
      faultType: 'Light is out',
      dateLabel: 'Today · 8:12 AM',
      status: MaintenanceTaskStatus.ongoing,
      priority: MaintenancePriority.high,
      technician: 'Field crew B',
      description: 'The north-facing red signal lamp is not illuminating.',
      photoCaption: 'Sample photo of the River Road signal lamp',
      authorityRemarks:
          'Report verified. Check the red lamp circuit and housing on site.',
      teamNotes: 'Crew is checking the circuit and lamp housing on site.',
    ),
    MaintenanceTask(
      taskId: 'MT-2178',
      reportId: 'SS-3015',
      junctionName: 'Pine Street & 9th Avenue',
      locationLabel: 'Springfield, IL',
      faultType: 'Light is out',
      dateLabel: 'Today · 7:50 AM',
      status: MaintenanceTaskStatus.ongoing,
      priority: MaintenancePriority.medium,
      technician: 'Field crew C',
      description: 'The left-turn arrow is dark during the protected phase.',
      photoCaption: 'Sample photo of the Pine Street turn arrow signal',
      authorityRemarks:
          'Turn-arrow outage confirmed. Verify the replacement module.',
      teamNotes: 'Replacement module fitted; running a final cycle test.',
    ),
    MaintenanceTask(
      taskId: 'MT-2169',
      reportId: 'SS-3018',
      junctionName: 'Central Avenue & 2nd Street',
      locationLabel: 'Springfield, IL',
      faultType: 'Damaged signal',
      dateLabel: 'Today · 7:20 AM',
      status: MaintenanceTaskStatus.completed,
      priority: MaintenancePriority.high,
      technician: 'Field crew A',
      description: 'The signal housing was tilted and the pedestrian button was loose.',
      photoCaption: 'Sample photo of the repaired Central Avenue signal',
      authorityRemarks:
          'Repair verified and signal operation passed the authority check.',
      teamNotes: 'Housing secured; button and signal operation tested successfully.',
    ),
    MaintenanceTask(
      taskId: 'MT-2162',
      reportId: 'SS-3013',
      junctionName: 'Cedar Boulevard & 5th Street',
      locationLabel: 'Springfield, IL',
      faultType: 'Signal not changing',
      dateLabel: 'Yesterday · 4:32 PM',
      status: MaintenanceTaskStatus.completed,
      priority: MaintenancePriority.medium,
      technician: 'Field crew B',
      description: 'The southbound traffic signal remained red after several cycles.',
      photoCaption: 'Sample photo of the Cedar Boulevard signal controller',
      authorityRemarks:
          'Authority confirmed normal signal sequencing after the repair.',
      teamNotes: 'Controller reset completed and normal sequence verified.',
    ),
    MaintenanceTask(
      taskId: 'MT-2154',
      reportId: 'SS-3012',
      junctionName: 'Lake Road & 1st Avenue',
      locationLabel: 'Springfield, IL',
      faultType: 'Other',
      dateLabel: 'Yesterday · 2:10 PM',
      status: MaintenanceTaskStatus.completed,
      priority: MaintenancePriority.low,
      technician: 'Field crew A',
      description: 'The audible crossing prompt was intermittent during the report.',
      photoCaption: 'Sample photo of the Lake Road pedestrian crossing',
      authorityRemarks:
          'Audible prompt issue confirmed and operation rechecked after repair.',
      teamNotes: 'Speaker connection repaired and audible prompt checked.',
    ),
  ];

  static const authorityReports = <AuthorityReport>[
    AuthorityReport(
      reportId: 'SS-3021',
      signalId: 'SIG-4412',
      junctionName: 'Main Street & 4th Avenue',
      faultType: 'Signal not changing',
      dateLabel: 'Today · 9:20 AM',
      reporterName: 'Taylor Morgan',
      description:
          'The signal stays red through multiple cycles, even when the cross street is clear.',
      photoCaption: 'Sample image of the Main Street signal',
      status: AuthorityReportStatus.pending,
      remarks: 'Awaiting the first authority review.',
    ),
    AuthorityReport(
      reportId: 'SS-3020',
      signalId: 'SIG-3795',
      junctionName: 'Oak Street & 8th Avenue',
      faultType: 'Incorrect timing',
      dateLabel: 'Today · 9:05 AM',
      reporterName: 'Avery Brooks',
      description:
          'The pedestrian phase ends before people can safely finish crossing.',
      photoCaption: 'Sample image of the Oak Street intersection',
      status: AuthorityReportStatus.verified,
      remarks: 'Signal timing issue confirmed from the submitted details.',
    ),
    AuthorityReport(
      reportId: 'SS-3019',
      signalId: 'SIG-2841',
      junctionName: 'River Road & Pine Street',
      faultType: 'Light is out',
      dateLabel: 'Today · 8:42 AM',
      reporterName: 'Jamie Chen',
      description:
          'The north-facing red signal lamp appears dark during the evening.',
      photoCaption: 'Sample image of the River Road traffic light',
      status: AuthorityReportStatus.assigned,
      remarks: 'Maintenance team assigned for an on-site inspection.',
    ),
    AuthorityReport(
      reportId: 'SS-3018',
      signalId: 'SIG-1906',
      junctionName: 'Central Avenue & 2nd Street',
      faultType: 'Damaged signal',
      dateLabel: 'Today · 8:15 AM',
      reporterName: 'Jordan Patel',
      description:
          'The signal housing is tilted and the pedestrian button is loose.',
      photoCaption: 'Sample image of the Central Avenue signal',
      status: AuthorityReportStatus.resolved,
      remarks: 'Signal was repaired and passed a function check.',
    ),
    AuthorityReport(
      reportId: 'SS-3017',
      signalId: 'SIG-5530',
      junctionName: 'Maple Street & 6th Avenue',
      faultType: 'Signal not changing',
      dateLabel: 'Today · 7:56 AM',
      reporterName: 'Riley Davis',
      description:
          'The eastbound signal does not advance after a vehicle stops at the line.',
      photoCaption: 'Sample image of the Maple Street signal',
      status: AuthorityReportStatus.pending,
      remarks: 'Report is queued for authority review.',
    ),
    AuthorityReport(
      reportId: 'SS-3016',
      signalId: 'SIG-7138',
      junctionName: 'Broadway & 3rd Street',
      faultType: 'Incorrect timing',
      dateLabel: 'Yesterday · 4:32 PM',
      reporterName: 'Morgan Lee',
      description:
          'Green time is noticeably shorter than the adjacent traffic phase.',
      photoCaption: 'Sample image of the Broadway intersection',
      status: AuthorityReportStatus.verified,
      remarks: 'Reported timing mismatch verified by the authority team.',
    ),
    AuthorityReport(
      reportId: 'SS-3015',
      signalId: 'SIG-6234',
      junctionName: 'Pine Street & 9th Avenue',
      faultType: 'Light is out',
      dateLabel: 'Yesterday · 3:48 PM',
      reporterName: 'Casey Rivera',
      description:
          'The left-turn arrow is not illuminated during the protected phase.',
      photoCaption: 'Sample image of the Pine Street signal',
      status: AuthorityReportStatus.assigned,
      remarks: 'Repair crew notified and assignment accepted.',
    ),
    AuthorityReport(
      reportId: 'SS-3014',
      signalId: 'SIG-8027',
      junctionName: 'West Avenue & Hill Road',
      faultType: 'Damaged signal',
      dateLabel: 'Yesterday · 2:20 PM',
      reporterName: 'Sam Wilson',
      description:
          'A signal head is visibly cracked and may be difficult to see.',
      photoCaption: 'Sample image of the West Avenue signal',
      status: AuthorityReportStatus.pending,
      remarks: 'Details are ready for a first review.',
    ),
    AuthorityReport(
      reportId: 'SS-3013',
      signalId: 'SIG-3209',
      junctionName: 'Cedar Boulevard & 5th Street',
      faultType: 'Signal not changing',
      dateLabel: 'Yesterday · 11:10 AM',
      reporterName: 'Alex Kim',
      description:
          'The southbound traffic signal remained red after several cycles.',
      photoCaption: 'Sample image of the Cedar Boulevard signal',
      status: AuthorityReportStatus.resolved,
      remarks: 'Controller reset completed and the signal is operating.',
    ),
    AuthorityReport(
      reportId: 'SS-3012',
      signalId: 'SIG-4591',
      junctionName: 'Lake Road & 1st Avenue',
      faultType: 'Other',
      dateLabel: 'Jun 28, 2026',
      reporterName: 'Drew Thompson',
      description:
          'The signal audible crossing prompt was intermittent during the report.',
      photoCaption: 'Sample image of the Lake Road intersection',
      status: AuthorityReportStatus.resolved,
      remarks: 'The reported issue was inspected and closed.',
    ),
  ];

  static const weeklyReportCounts = <WeeklyReportCount>[
    WeeklyReportCount(dayLabel: 'Mon', count: 5),
    WeeklyReportCount(dayLabel: 'Tue', count: 8),
    WeeklyReportCount(dayLabel: 'Wed', count: 6),
    WeeklyReportCount(dayLabel: 'Thu', count: 9),
    WeeklyReportCount(dayLabel: 'Fri', count: 12),
    WeeklyReportCount(dayLabel: 'Sat', count: 7),
    WeeklyReportCount(dayLabel: 'Sun', count: 10),
  ];

  static const reportTrackingMilestones = <ReportTrackingMilestone>[
    ReportTrackingMilestone(
      stage: ReportTrackingStage.submitted,
      dateLabel: 'Dec 30, 2026 · 9:20 AM',
      remarks: 'Your report was received and added to the review queue.',
      pendingRemarks: 'The report has not been submitted yet.',
    ),
    ReportTrackingMilestone(
      stage: ReportTrackingStage.underReview,
      dateLabel: 'Dec 30, 2026 · 9:42 AM',
      remarks: 'A traffic authority member is checking the report details.',
      pendingRemarks: 'Waiting for the initial report review.',
    ),
    ReportTrackingMilestone(
      stage: ReportTrackingStage.verified,
      dateLabel: 'Dec 30, 2026 · 10:05 AM',
      remarks: 'The signal fault and junction details were verified.',
      pendingRemarks: 'The report must be reviewed before it can be verified.',
    ),
    ReportTrackingMilestone(
      stage: ReportTrackingStage.assigned,
      dateLabel: 'Dec 30, 2026 · 10:24 AM',
      remarks: 'A maintenance team has been assigned to this junction.',
      pendingRemarks: 'A maintenance team will be assigned after verification.',
    ),
    ReportTrackingMilestone(
      stage: ReportTrackingStage.inProgress,
      dateLabel: 'Dec 30, 2026 · 11:10 AM',
      remarks: 'The maintenance team has started inspecting the signal.',
      pendingRemarks: 'Repair work has not started yet.',
    ),
    ReportTrackingMilestone(
      stage: ReportTrackingStage.resolved,
      dateLabel: 'Dec 30, 2026 · 12:35 PM',
      remarks: 'The signal was tested and confirmed to be working.',
      pendingRemarks: 'Resolution follows repairs and final safety checks.',
    ),
  ];

  static const trafficSignalReports = <TrafficSignalReport>[
    TrafficSignalReport(
      reportId: 'SS-2048',
      junctionName: 'Main Street & 4th Avenue',
      faultType: 'Signal not changing',
      dateLabel: 'Today · 9:20 AM',
      photoCaption: 'Main Street signal',
      status: SignalReportStatus.teamAssigned,
    ),
    TrafficSignalReport(
      reportId: 'SS-2041',
      junctionName: 'Oak Street & 8th Avenue',
      faultType: 'Incorrect timing',
      dateLabel: 'Jun 28, 2026',
      photoCaption: 'Oak Street intersection',
      status: SignalReportStatus.resolved,
    ),
    TrafficSignalReport(
      reportId: 'SS-2039',
      junctionName: 'River Road & Pine Street',
      faultType: 'Light is out',
      dateLabel: 'Jun 26, 2026',
      photoCaption: 'River Road traffic light',
      status: SignalReportStatus.underReview,
    ),
    TrafficSignalReport(
      reportId: 'SS-2036',
      junctionName: 'Central Avenue & 2nd Street',
      faultType: 'Damaged signal',
      dateLabel: 'Jun 24, 2026',
      photoCaption: 'Central Avenue signal post',
      status: SignalReportStatus.submitted,
    ),
    TrafficSignalReport(
      reportId: 'SS-2028',
      junctionName: 'Main Street & 3rd Avenue',
      faultType: 'Signal not changing',
      dateLabel: 'Jun 21, 2026',
      photoCaption: 'Main Street crossing',
      status: SignalReportStatus.resolved,
    ),
    TrafficSignalReport(
      reportId: 'SS-2022',
      junctionName: 'Oak Street & 7th Avenue',
      faultType: 'Other',
      dateLabel: 'Jun 18, 2026',
      photoCaption: 'Oak Street signal',
      status: SignalReportStatus.resolved,
    ),
  ];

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
