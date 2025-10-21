import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/location_failure.dart';
import '../../domain/entities/map_entities.dart';
import '../../domain/entities/map_value_objects.dart';
import '../../domain/repositories/i_location_repository.dart';
import '../../../auth/domain/entities/auth_entities.dart';
import '../datasource/location_local_data_source.dart';
import '../datasource/location_remote_data_source.dart';

@LazySingleton(as: ILocationRepository)
class LocationRepositoryImpl implements ILocationRepository {
  final ILocationRemoteDataSource remote;
  final ILocationLocalDataSource local;

  const LocationRepositoryImpl(this.remote, this.local);

  // ───────── Permissions ─────────
  @override
  Future<Either<LocationFailure, PermissionState>> ensurePermissions() async {
    try {
      final p = await remote.ensurePermissions();
      return right(p);
    } on _PermissionDenied {
      return left(const LocationFailure.permissionDenied());
    } on _PermissionPermanentlyDenied {
      return left(const LocationFailure.permissionPermanentlyDenied());
    } on _ServiceDisabled {
      return left(const LocationFailure.serviceDisabled());
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }

  // ───────── Current / Last Known ─────────
  @override
  Future<Either<LocationFailure, GeoSnapshot>> getCurrentSnapshot({
    Duration? timeout,
    bool highAccuracy = true,
  }) async {
    try {
      final s = await remote.getCurrentSnapshot(
        timeout: timeout,
        highAccuracy: highAccuracy,
      );
      await local.saveSnapshot(s);
      return right(s);
    } on TimeoutException {
      return left(const LocationFailure.timeout());
    } on _PermissionDenied {
      return left(const LocationFailure.permissionDenied());
    } on _ServiceDisabled {
      return left(const LocationFailure.serviceDisabled());
    } on _PositionUnavailable {
      return left(const LocationFailure.positionUnavailable());
    } on _NetworkError {
      return left(const LocationFailure.networkError());
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }

  @override
  Future<Either<LocationFailure, GeoSnapshot>> getLastKnownSnapshot() async {
    try {
      final cached = await local.readSnapshot();
      if (cached != null) return right(cached);

      final last = await remote.getLastKnownSnapshot();
      if (last != null) {
        await local.saveSnapshot(last);
        return right(last);
      }
      return left(const LocationFailure.positionUnavailable());
    } on _PermissionDenied {
      return left(const LocationFailure.permissionDenied());
    } on _ServiceDisabled {
      return left(const LocationFailure.serviceDisabled());
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }

  // ───────── Geocoding ─────────
  @override
  Future<Either<LocationFailure, AddressEntity>> reverseGeocode(
    GeoPointVO p,
  ) async {
    try {
      final a = await remote.reverseGeocode(p);
      return right(a);
    } on _NetworkError {
      return left(const LocationFailure.networkError());
    } on _GeocodingFailed {
      return left(const LocationFailure.geocodingFailed());
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }

  @override
  Future<Either<LocationFailure, AddressEntity>> forwardGeocode(
    String q,
  ) async {
    try {
      final a = await remote.forwardGeocode(q);
      return right(a);
    } on _NetworkError {
      return left(const LocationFailure.networkError());
    } on _GeocodingFailed {
      return left(const LocationFailure.geocodingFailed());
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }

  // ───────── Stream ─────────
  @override
  Stream<Either<LocationFailure, GeoSnapshot>> watchSnapshots({
    bool highAccuracy = false,
  }) async* {
    try {
      await for (final snap in remote.watchSnapshots(
        highAccuracy: highAccuracy,
      )) {
        // Optionally cache each tick
        unawaited(local.saveSnapshot(snap));
        yield right(snap);
      }
    } on _PermissionDenied {
      yield left(const LocationFailure.permissionDenied());
    } on _ServiceDisabled {
      yield left(const LocationFailure.serviceDisabled());
    } on _NetworkError {
      yield left(const LocationFailure.networkError());
    } catch (_) {
      yield left(const LocationFailure.unknown());
    }
  }

  // ───────── Cache ─────────
  @override
  Future<Either<LocationFailure, Unit>> cacheSnapshot(GeoSnapshot s) async {
    try {
      await local.saveSnapshot(s);
      return right(unit);
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }

  @override
  Future<Either<LocationFailure, Option<GeoSnapshot>>>
  getCachedSnapshot() async {
    try {
      final s = await local.readSnapshot();
      return right(optionOf(s));
    } catch (_) {
      return left(const LocationFailure.unknown());
    }
  }
}

/// NOTE:
/// Replace these private exception classes with your real ones:
/// - from Geolocator: PermissionDeniedException, LocationServiceDisabledException, etc.
/// - from Dio/HTTP: SocketException, DioException, etc.
class _PermissionDenied implements Exception {}

class _PermissionPermanentlyDenied implements Exception {}

class _ServiceDisabled implements Exception {}

class _PositionUnavailable implements Exception {}

class _NetworkError implements Exception {}

class _GeocodingFailed implements Exception {}
