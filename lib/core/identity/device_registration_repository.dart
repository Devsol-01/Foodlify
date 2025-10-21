import '../utils/result.dart';
import 'device_registration_request.dart';
import 'device_registration_response.dart';

abstract class DeviceRegistrationRepository {
  /// Registers device  info (device id, os, model, push token) with backend.
  Future<Result<DeviceRegistrationResponse>> registerDevice(
    DeviceRegistrationRequest request,
  );
}
