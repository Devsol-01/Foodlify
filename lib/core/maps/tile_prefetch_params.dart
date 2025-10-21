import '../location/geo_types.dart';

enum PrefetchPriority { low, normal, high }

class TilePrefetchParams {
  final GeoBounds bounds;
  final int zoomMin;
  final int zoomMax;
  final PrefetchPriority priority;
  final int timeoutMs;

  const TilePrefetchParams({
    required this.bounds,
    required this.zoomMin,
    required this.zoomMax,
    this.priority = PrefetchPriority.normal,
    this.timeoutMs = 30000,
  });
}
