class TileCacheStats {
  final int files;
  final int bytes;
  final DateTime lastUpdated;

  const TileCacheStats({
    required this.files,
    required this.bytes,
    required this.lastUpdated,
  });
}
