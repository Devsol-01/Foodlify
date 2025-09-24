import 'dart:convert';

import 'package:injectable/injectable.dart';
import '../../../../core/storage/key_value_store.dart';
import '../../domain/entities/auth_entities.dart';

abstract class AuthLocalDataSource {
  Future<void> saveSession(AuthSession session);
  Future<AuthSession?> readSession();
  Future<void> clearSession();

  // Optional helpers (device/push/geo)
  Future<void> saveDevice(DeviceInfo device);
  Future<DeviceInfo?> readDevice();

  Future<void> saveLastGeo(GeoSnapshot snapshot);
  Future<GeoSnapshot?> readLastGeo();

  // 👇 Add this helper
  Future<String?> readAccessToken();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _kSession = 'secure.auth.session';
  static const _kDevice  = 'secure.device.info';
  static const _kGeo     = 'kv.geo.last';

  final KeyValueStore _store;
  AuthLocalDataSourceImpl(this._store);

  @override
  Future<void> saveSession(AuthSession session) async {
    final json = jsonEncode({
      'userId': session.userId.getOrCrash(),
      'isGuest': session.isGuest,
      'provider': session.provider.name,
      'accessToken': session.accessToken.getOrCrash(),
      'refreshToken': session.refreshToken.getOrCrash(),
      'expiry': session.expiry.toIso8601String(),
      'profile': {
        'firstName': session.profile.firstName.getOrCrash(),
        'lastName': session.profile.lastName?.getOrElse(''),
        'avatarUrl': session.profile.avatarUrl?.getOrElse(''),
        'createdAt': session.profile.createdAt.toIso8601String(),
        'hasGoogle': session.profile.hasGoogle,
        'hasApple': session.profile.hasApple,
        'hasOtp': session.profile.hasOtp,
      },
    });
    await _store.write(_kSession, json);
  }

  @override
  Future<AuthSession?> readSession() async {
    final raw = await _store.read(_kSession);
    if (raw == null) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    // Keep unimplemented for now until your DTOs are ready:
    // TODO: return SessionDto.fromJson(map).toDomain();
    return null;
  }

  @override
  Future<void> clearSession() async {
    await _store.remove(_kSession);
    await _store.remove(_kDevice);
    await _store.remove(_kGeo);
  }

  @override
  Future<void> saveDevice(DeviceInfo device) async {
    final json = jsonEncode({
      'deviceId': device.deviceId.getOrCrash(),
      'platform': device.platform.name,
      'pushToken': device.pushToken?.getOrElse(''),
      'appVersion': device.appVersion.getOrCrash(),
    });
    await _store.write(_kDevice, json);
  }

  @override
  Future<DeviceInfo?> readDevice() async {
    final raw = await _store.read(_kDevice);
    if (raw == null) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    // TODO: DeviceInfoDto.fromJson(map).toDomain()
    return null;
  }

  @override
  Future<void> saveLastGeo(GeoSnapshot snapshot) async {
    final json = jsonEncode({
      'lat': snapshot.point.latOrCrash,
      'lng': snapshot.point.lngOrCrash,
      'accuracy': snapshot.accuracyMeters,
      'timestamp': snapshot.timestamp.toIso8601String(),
    });
    await _store.write(_kGeo, json);
  }

  @override
  Future<GeoSnapshot?> readLastGeo() async {
    final raw = await _store.read(_kGeo);
    if (raw == null) return null;
    final map = jsonDecode(raw) as Map<String, dynamic>;
    // TODO: GeoSnapshotDto.fromJson(map).toDomain()
    return null;
  }

  // 👇 Minimal helper to get token now (no DTOs needed)
  @override
  Future<String?> readAccessToken() async {
    final raw = await _store.read(_kSession);
    if (raw == null) return null;
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      final token = map['accessToken'] as String?;
      return (token != null && token.isNotEmpty) ? token : null;
    } catch (_) {
      return null;
    }
  }
}