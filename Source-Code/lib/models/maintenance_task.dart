enum MaintenanceTaskStatus {
  assigned('Assigned'),
  pendingRepair('Pending repair'),
  ongoing('Ongoing'),
  completed('Completed');

  const MaintenanceTaskStatus(this.label);

  final String label;
}

enum MaintenancePriority {
  high('High'),
  medium('Medium'),
  low('Low');

  const MaintenancePriority(this.label);

  final String label;
}

class MaintenanceTask {
  const MaintenanceTask({
    required this.taskId,
    required this.reportId,
    required this.junctionName,
    required this.locationLabel,
    required this.faultType,
    required this.dateLabel,
    required this.status,
    required this.priority,
    required this.technician,
    required this.description,
    required this.photoCaption,
    required this.authorityRemarks,
    required this.teamNotes,
  });

  final String taskId;
  final String reportId;
  final String junctionName;
  final String locationLabel;
  final String faultType;
  final String dateLabel;
  final MaintenanceTaskStatus status;
  final MaintenancePriority priority;
  final String technician;
  final String description;
  final String photoCaption;
  final String authorityRemarks;
  final String teamNotes;
}
