import 'package:dartz/dartz.dart';
import '../entities/location_failure.dart';
import '../entities/map_entities.dart';
import '../entities/map_value_objects.dart';
import '../repositories/i_location_repository.dart';
import '../../../auth/domain/entities/auth_entities.dart';

class EnsurePermissions {
  final ILocationRepository repo;
  EnsurePermissions(this.repo);
  Future<Either<LocationFailure, PermissionState>> call() =>
      repo.ensurePermissions();
}

class GetCurrentSnapshot {
  final ILocationRepository repo;
  GetCurrentSnapshot(this.repo);
  Future<Either<LocationFailure, GeoSnapshot>> call({
    Duration? timeout,
    bool highAccuracy = true,
  }) => repo.getCurrentSnapshot(timeout: timeout, highAccuracy: highAccuracy);
}

class GetLastKnownSnapshot {
  final ILocationRepository repo;
  GetLastKnownSnapshot(this.repo);
  Future<Either<LocationFailure, GeoSnapshot>> call() =>
      repo.getLastKnownSnapshot();
}

class ReverseGeocode {
  final ILocationRepository repo;
  ReverseGeocode(this.repo);
  Future<Either<LocationFailure, AddressEntity>> call(GeoPointVO p) =>
      repo.reverseGeocode(p);
}

class ForwardGeocode {
  final ILocationRepository repo;
  ForwardGeocode(this.repo);
  Future<Either<LocationFailure, AddressEntity>> call(String q) =>
      repo.forwardGeocode(q);
}

class WatchSnapshots {
  final ILocationRepository repo;
  WatchSnapshots(this.repo);
  Stream<Either<LocationFailure, GeoSnapshot>> call({
    bool highAccuracy = false,
  }) => repo.watchSnapshots(highAccuracy: highAccuracy);
}

class CacheSnapshot {
  final ILocationRepository repo;
  CacheSnapshot(this.repo);
  Future<Either<LocationFailure, Unit>> call(GeoSnapshot s) =>
      repo.cacheSnapshot(s);
}

class GetCachedSnapshot {
  final ILocationRepository repo;
  GetCachedSnapshot(this.repo);
  Future<Either<LocationFailure, Option<GeoSnapshot>>> call() =>
      repo.getCachedSnapshot();
}
