abstract class CacheRepository {
  bool has(String key);
  T? get<T>(String key);
  Future<void> set<T>(String key, T value);
  Future<void> clear(String key);
}
