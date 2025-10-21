import '../config/config_entity.dart';

class BootstrapResult {
  final bool hasNetwork;
  final bool hasCache;
  final String guestToken;
  final String deviceFingerprint;
  final ConfigEntity remoteConfig;

  const BootstrapResult({
    required this.hasNetwork,
    required this.hasCache,
    required this.guestToken,
    required this.deviceFingerprint,
    required this.remoteConfig,
  });
}
