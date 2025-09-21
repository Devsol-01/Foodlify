/// Provides auth material (tokens/keys) for connecting to the broker.
abstract class PubSubAuthContext {
  Future<String?> accessToken();     // e.g., JWT for WS/MQTT
  Map<String, String> connectionMeta(); // deviceId, appVersion, etc.
}