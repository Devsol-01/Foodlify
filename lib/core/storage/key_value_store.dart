// lib/core/storage/key_value_store.dart
import 'package:injectable/injectable.dart';

abstract class KeyValueStore {
  Future<void> write(String key, String value);
  Future<String?> read(String key);
  Future<void> remove(String key);
}

@LazySingleton(as: KeyValueStore)
class InMemoryStore implements KeyValueStore {
  final _m = <String, String>{};
  @override
  Future<void> write(String key, String value) async => _m[key] = value;
  @override
  Future<String?> read(String key) async => _m[key];
  @override
  Future<void> remove(String key) async => _m.remove(key);
}
