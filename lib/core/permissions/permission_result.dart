import 'permission_status.dart';

class PermissionResult {
  final PermissionStatus status;
  final bool didPrompt;

  const PermissionResult({required this.status, required this.didPrompt});

  bool get isGranted =>
      status == PermissionStatus.granted || status == PermissionStatus.limited;
}
