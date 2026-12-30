enum AuthorityReportStatus {
  pending('Pending'),
  verified('Verified'),
  assigned('Assigned'),
  resolved('Resolved');

  const AuthorityReportStatus(this.label);

  final String label;
}

class AuthorityReport {
  const AuthorityReport({
    required this.reportId,
    required this.signalId,
    required this.junctionName,
    this.locationLabel = 'Springfield, IL',
    required this.faultType,
    required this.dateLabel,
    required this.reporterName,
    required this.description,
    required this.photoCaption,
    required this.status,
    required this.remarks,
  });

  final String reportId;
  final String signalId;
  final String junctionName;
  final String locationLabel;
  final String faultType;
  final String dateLabel;
  final String reporterName;
  final String description;
  final String photoCaption;
  final AuthorityReportStatus status;
  final String remarks;
}

class WeeklyReportCount {
  const WeeklyReportCount({
    required this.dayLabel,
    required this.count,
  });

  final String dayLabel;
  final int count;
}
