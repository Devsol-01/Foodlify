import 'package:dartz/dartz.dart';
import '../entities/location_failure.dart';
import '../entities/map_entities.dart';
import '../entities/map_value_objects.dart';
import '../../../auth/domain/entities/auth_entities.dart'; // for PermissionState

abstract class ILocationRepository {
  /// Ask for permissions; returns current PermissionState
  Future<Either<LocationFailure, PermissionState>> ensurePermissions();

  /// Single fresh snapshot (with timeout protection).
  Future<Either<LocationFailure, GeoSnapshot>> getCurrentSnapshot({
    Duration? timeout,
    bool highAccuracy = true,
  });

  /// Best-effort last known location (cached or platform lastKnown).
  Future<Either<LocationFailure, GeoSnapshot>> getLastKnownSnapshot();

  /// Reverse geocode a point -> AddressEntity.
  Future<Either<LocationFailure, AddressEntity>> reverseGeocode(
    GeoPointVO point,
  );

  /// Forward geocode a query string -> AddressEntity (first/best result).
  Future<Either<LocationFailure, AddressEntity>> forwardGeocode(String query);

  /// Stream live location updates (repository keeps backpressure & permission checks).
  Stream<Either<LocationFailure, GeoSnapshot>> watchSnapshots({
    bool highAccuracy = false,
  });

  /// Cache helpers
  Future<Either<LocationFailure, Unit>> cacheSnapshot(GeoSnapshot snapshot);
  Future<Either<LocationFailure, Option<GeoSnapshot>>> getCachedSnapshot();
}
