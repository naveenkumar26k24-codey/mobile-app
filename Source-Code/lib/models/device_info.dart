enum DeviceKind {
  phone,
  laptop,
  tablet,
  desktop,
}

class DeviceInfo {
  const DeviceInfo({
    required this.kind,
    required this.name,
    required this.detail,
    required this.status,
  });

  final DeviceKind kind;
  final String name;
  final String detail;
  final String status;
}
