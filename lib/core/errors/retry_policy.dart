import 'app_error.dart';

abstract class RetryPolicy {
  bool shouldRetry(AppError error, int attempt);
  Duration backoffFor(AppError error, int attempt);
}
