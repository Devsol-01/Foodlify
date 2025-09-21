/// Declarative toggle of which bootstrap steps to run.
/// Keep this immutable so it can be logged, cached, or tested deterministically.
class BootstrapPlan {
  final bool runSilentChecks;        // network, cache, guest token, fingerprint, config
  final bool warmMapEngine;          // map SDK init + renderer warm-up
  final bool registerDevice;         // POST device endpoint to API
  final bool startMessagingListener; // subscribe to push/in-app feedback stream
  final bool prefetchTiles;          // optional: map tiles/routes prefetch

  const BootstrapPlan({
    this.runSilentChecks = true,
    this.warmMapEngine = true,
    this.registerDevice = true,
    this.startMessagingListener = true,
    this.prefetchTiles = false,
  });

  /// A minimal plan for ultra-fast cold starts.
  const BootstrapPlan.minimal()
      : runSilentChecks = true,
        warmMapEngine = false,
        registerDevice = false,
        startMessagingListener = false,
        prefetchTiles = false;

  /// A comprehensive plan for first-run experiences.
  const BootstrapPlan.full()
      : runSilentChecks = true,
        warmMapEngine = true,
        registerDevice = true,
        startMessagingListener = true,
        prefetchTiles = true;

  /// Create a modified copy.
  BootstrapPlan copyWith({
    bool? runSilentChecks,
    bool? warmMapEngine,
    bool? registerDevice,
    bool? startMessagingListener,
    bool? prefetchTiles,
  }) {
    return BootstrapPlan(
      runSilentChecks: runSilentChecks ?? this.runSilentChecks,
      warmMapEngine: warmMapEngine ?? this.warmMapEngine,
      registerDevice: registerDevice ?? this.registerDevice,
      startMessagingListener: startMessagingListener ?? this.startMessagingListener,
      prefetchTiles: prefetchTiles ?? this.prefetchTiles,
    );
  }

  @override
  String toString() => 'BootstrapPlan('
      'silent=$runSilentChecks, map=$warmMapEngine, register=$registerDevice, '
      'msg=$startMessagingListener, prefetch=$prefetchTiles)';
}