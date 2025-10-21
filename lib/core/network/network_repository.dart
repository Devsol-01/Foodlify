import '../utils/result.dart';
import 'connectivity_status.dart';

abstract class NetworkRepository {
  Future<bool> isOnline();
  Stream<ConnectivityStatus> onConnectivityChanged();
  Future<Result<void>> ping({String? endpoint});
}
