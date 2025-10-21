import '../../domain/entities/map_entities.dart';
import '../../domain/entities/map_value_objects.dart';
import '../../../auth/domain/entities/auth_entities.dart'; // PermissionState

/// “Platform + HTTP” facade:
/// - platform location (geolocator, etc.)
/// - reverse/forward geocoding (Dio → your API or Google/Mapbox/etc.)
abstract class ILocationRemoteDataSource {
  /// Ask permissions → PermissionState
  Future<PermissionState> ensurePermissions();

  /// platform current location (throws on permission/service issues)
  Future<GeoSnapshot> getCurrentSnapshot({
    Duration? timeout,
    bool highAccuracy = true,
  });

  /// platform last known (nullable if platform has none)
  Future<GeoSnapshot?> getLastKnownSnapshot();

  /// reverse geocode via HTTP → AddressEntity
  Future<AddressEntity> reverseGeocode(GeoPointVO point);

  /// forward geocode via HTTP → AddressEntity
  Future<AddressEntity> forwardGeocode(String query);

  /// live stream from platform
  Stream<GeoSnapshot> watchSnapshots({bool highAccuracy = false});
}
