import 'config_entity.dart';
import '../utils/result.dart';

abstract class ConfigRepository {
  Future<Result<ConfigEntity>> fetchRemote();
  Future<ConfigEntity?> getLocal();
  Future<void> saveLocal(ConfigEntity entity);
}
