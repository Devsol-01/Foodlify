abstract class TelemetryRepository {
  void track(String eventName, {Map<String, Object?> props = const {}});
  void screen(String name, {Map<String, Object?> props = const {}});
  void timing(String name, int ms, {Map<String, Object?> props = const {}});
}
