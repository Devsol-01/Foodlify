abstract class LogRepository {
  void info(String message, {Map<String, Object?> context = const {}});
  void warn(String message, {Map<String, Object?> context = const {}});
  void error(
    String message, {
    Object? throwable,
    StackTrace? stack,
    Map<String, Object?> context = const {},
  });
  Future<void> capture(
    Object error,
    StackTrace stack, {
    Map<String, Object?> context = const {},
  });
  void breadcrumb(
    String category,
    String message, {
    Map<String, Object?> data = const {},
  });
  void setUser(String userId, {Map<String, Object?> traits = const {}});
  Future<void> flush();
}
