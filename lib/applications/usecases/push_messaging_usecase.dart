
import '../../core/utils/result.dart';

/// Ensures push stack is initialized (SDK, channels/categories if needed).
abstract class InitializePushMessagingUseCase {
  Future<void> call();
}


/// Reads the current device push token and upserts it to backend if changed.
abstract class SyncPushTokenUseCase {
  Future<Result<void>> call();
}