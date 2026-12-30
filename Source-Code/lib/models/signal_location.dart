class SignalLocation {
  const SignalLocation({
    required this.junctionName,
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  final String junctionName;
  final String address;
  final double latitude;
  final double longitude;

  String get coordinateLabel =>
      '${latitude.toStringAsFixed(5)}, ${longitude.toStringAsFixed(5)}';

  String get formLabel => '$junctionName, $address';
}
