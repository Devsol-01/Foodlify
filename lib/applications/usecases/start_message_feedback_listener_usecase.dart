import '../../core/utils/result.dart';

/// Starts the push/in-app messaging feedback listener (delivered/opened/action events).
abstract class StartMessageFeedbackListenerUseCase {
  /// Begins listening; idempotent implementations should be safe to call multiple times.
  Future<Result<void>> call();
}
