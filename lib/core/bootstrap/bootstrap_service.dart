import '../utils/result.dart';
import 'bootstrap_result.dart';

abstract class BootstrapService {
  Future<Result<BootstrapResult>> runBootstrap();
}
