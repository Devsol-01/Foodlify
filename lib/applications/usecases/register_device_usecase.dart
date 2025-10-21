import '../../core/utils/result.dart';
import '../../core/identity/device_registration_request.dart';
import '../../core/identity/device_registration_response.dart';

/// Registers the device endpoint with the backend (device_id, os, model, push token, ip).
abstract class RegisterDeviceUseCase {
  /// Performs registration; server should upsert and return an acknowledgement/assigned id.
  Future<Result<DeviceRegistrationResponse>> call(
    DeviceRegistrationRequest request,
  );
}
