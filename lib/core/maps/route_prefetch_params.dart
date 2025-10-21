import '../location/geo_types.dart';

class RoutePrefetchParams {
  final List<LatLng> polyline;
  final int radiusMeters;
  final List<int> zooms;

  const RoutePrefetchParams({
    required this.polyline,
    required this.radiusMeters,
    required this.zooms,
  });
}
