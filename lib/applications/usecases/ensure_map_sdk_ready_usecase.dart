import '../../core/utils/result.dart';
import '../../core/maps/map_ready_status.dart';

/// Initializes the map SDK and warms the renderer for faster first paint.
abstract class EnsureMapSdkReadyUseCase {
  /// Ensures SDK is ready; returns details of readiness in [MapReadyStatus].
  Future<Result<MapReadyStatus>> call();
}
