import '../../../auth/domain/entities/auth_entities.dart';

abstract class ILocationLocalDataSource {
  Future<void> saveSnapshot(GeoSnapshot snapshot);
  Future<GeoSnapshot?> readSnapshot();
  Future<void> clearSnapshot();
}
