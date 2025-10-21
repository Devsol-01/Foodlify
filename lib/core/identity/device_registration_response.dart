class DeviceRegistrationResponse {
  final bool success;
  final String? assignedId;
  final String? message;

  const DeviceRegistrationResponse({
    required this.success,
    this.assignedId,
    this.message,
  });
}
