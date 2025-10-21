import '../../core/utils/result.dart';
import '../../core/bootstrap/bootstrap_result.dart';

/// Orchestrates silent checks (network, cache presence, guest token, fingerprint, config).
abstract class RunBootstrapUseCase {
  /// Executes the silent checks; returns a [BootstrapResult] or an error wrapped in [Err].
  Future<Result<BootstrapResult>> call();
}
