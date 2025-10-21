abstract class IdentityRepository {
  Future<String> getOrCreateGuestToken();
  Future<String> getOrCreateDeviceFingerprint();
}
