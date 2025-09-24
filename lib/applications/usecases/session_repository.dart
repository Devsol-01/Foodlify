import 'package:foodlify/features/auth/domain/entities/auth_entities.dart';


/// Local persistence for session; must be synchronous or very fast to avoid splash flicker.
abstract class SessionRepository {
  AuthSession? readCurrent();                 // read from secure storage/memory
  Future<void> write(AuthSession session);    // atomic write
  Future<void> clear();                   // wipe all session data
}