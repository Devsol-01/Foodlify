class DeviceRegistrationRequest {
  final String deviceId;
  final String os;
  final String model;
  final String? pushToken;

  const DeviceRegistrationRequest({
    required this.deviceId,
    required this.os,
    required this.model,
    this.pushToken,
  });

  Map<String, dynamic> toJson() => {
    'device_id': deviceId,
    'os': os,
    'model': model,
    'push_token': pushToken,
  };
}
