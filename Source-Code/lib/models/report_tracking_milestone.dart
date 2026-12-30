enum ReportTrackingStage {
  submitted('Submitted'),
  underReview('Under review'),
  verified('Verified'),
  assigned('Assigned'),
  inProgress('In progress'),
  resolved('Resolved');

  const ReportTrackingStage(this.label);

  final String label;
}

class ReportTrackingMilestone {
  const ReportTrackingMilestone({
    required this.stage,
    required this.dateLabel,
    required this.remarks,
    required this.pendingRemarks,
  });

  final ReportTrackingStage stage;
  final String dateLabel;
  final String remarks;
  final String pendingRemarks;
}
