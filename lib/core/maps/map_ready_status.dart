class MapReadyStatus {
  final bool sdkInitialized;
  final bool rendererWarmed;
  final bool cacheWritable;

  const MapReadyStatus({
    required this.sdkInitialized,
    required this.rendererWarmed,
    required this.cacheWritable,
  });
}
