import '../utils/result.dart';
import 'permission_status.dart';
import 'permission_result.dart';

abstract class PermissionRepository {
  Future<PermissionStatus> pushStatus();
  Future<PermissionStatus> locationStatus();

  /// Triggers OS prompt as needed.
  Future<Result<PermissionResult>> requestPush();

  /// Triggers OS prompt as needed.
  Future<Result<PermissionResult>> requestLocation();
}
