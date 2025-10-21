import 'package:injectable/injectable.dart';

import '../../../../applications/usecases/session_repository.dart';
import '../../../../core/config/log_repository.dart';
import '../../domain/entities/auth_entities.dart';

/// Keys for secure store
class _Keys {
  static const sessionJson = 'auth_session_json';
}

/// Example JSON serializer (replace with proper mapper)
AuthSession? _decodeSession(String? raw) {
  if (raw == null) return null;
  try {
    // TODO: plug in your actual serializer (json_serializable / freezed)
    // For now: return null to indicate stub
    return null;
  } catch (_) {
    return null;
  }
}

String _encodeSession(AuthSession session) {
  // TODO: serialize to JSON string
  return '{}';
}

@LazySingleton(as: SessionRepository)
class SessionRepositoryImpl implements SessionRepository {
  final SecureStore store;
  final LogRepository log;

  AuthSession? _cached;

  SessionRepositoryImpl(this.store, this.log);

  @override
  AuthSession? readCurrent() {
    if (_cached != null) return _cached;
    final raw = store.readSync(_Keys.sessionJson);
    final session = _decodeSession(raw);
    _cached = session;
    return session;
  }

  @override
  Future<void> write(AuthSession session) async {
    _cached = session;
    final encoded = _encodeSession(session);
    await store.write(_Keys.sessionJson, encoded);
    log.info(
      'session_saved',
      context: {
        'guest': session.isGuest,
        'expiry': session.expiry.toIso8601String(),
      },
    );
  }

  @override
  Future<void> clear() async {
    _cached = null;
    await store.delete(_Keys.sessionJson);
    log.info('session_cleared');
  }
}

/// Abstraction over secure storage (Keychain/Keystore).
/// Provide a platform implementation (flutter_secure_storage etc.)
abstract class SecureStore {
  Future<void> write(String key, String value);

  /// Sync read for fast splash decisions (in-memory cache or platform sync if possible).
  String? readSync(String key);

  Future<String?> read(String key);

  Future<void> delete(String key);

  Future<void> clear();
}
