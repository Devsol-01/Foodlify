
import 'bootstrap_plan.dart';

/// Coordinates the startup sequence using the provided [BootstrapPlan].
abstract class BootstrapRunner {
  /// Executes the bootstrap steps described by [plan].
  /// Implementations should be side-effect free in construction and perform all work here.
  Future<void> run(BootstrapPlan plan);
}


