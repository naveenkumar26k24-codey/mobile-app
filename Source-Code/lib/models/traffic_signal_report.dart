enum SignalReportStatus {
  submitted('Submitted'),
  underReview('Under review'),
  teamAssigned('Team assigned'),
  resolved('Resolved');

  const SignalReportStatus(this.label);

  final String label;
}

class TrafficSignalReport {
  const TrafficSignalReport({
    required this.reportId,
    required this.junctionName,
    required this.faultType,
    required this.dateLabel,
    required this.photoCaption,
    required this.status,
  });

  final String reportId;
  final String junctionName;
  final String faultType;
  final String dateLabel;
  final String photoCaption;
  final SignalReportStatus status;
}
