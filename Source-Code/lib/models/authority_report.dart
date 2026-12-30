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
    required this.junctionName,
    required this.faultType,
    required this.dateLabel,
    required this.status,
    required this.remarks,
  });

  final String reportId;
  final String junctionName;
  final String faultType;
  final String dateLabel;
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
