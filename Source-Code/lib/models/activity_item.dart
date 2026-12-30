enum ActivityKind {
  photos,
  files,
  backup,
  device,
}

class ActivityItem {
  const ActivityItem({
    required this.kind,
    required this.title,
    required this.detail,
    required this.shortTime,
    required this.fullTime,
  });

  final ActivityKind kind;
  final String title;
  final String detail;
  final String shortTime;
  final String fullTime;
}
