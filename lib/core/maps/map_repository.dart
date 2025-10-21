import '../utils/result.dart';
import 'map_ready_status.dart';
import 'tile_prefetch_params.dart';
import 'route_prefetch_params.dart';
import 'prefetch_report.dart';
import 'tile_cache_stats.dart';

abstract class MapRepository {
  Future<Result<MapReadyStatus>> ensureSdkInitialized();
  Future<Result<void>> warmRenderer();
  Future<Result<PrefetchReport>> prefetchTiles(TilePrefetchParams params);
  Future<Result<PrefetchReport>> prefetchRoute(RoutePrefetchParams params);
  Future<Result<void>> clearTileCache();
  Future<Result<TileCacheStats>> tileCacheStats();
}
