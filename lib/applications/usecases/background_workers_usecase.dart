/// Starts/initializes the background work manager and schedules default jobs.
abstract class StartBackgroundWorkersUseCase {
  Future<void> call();
}

/// Stops/cancels background workers (e.g., on logout).
abstract class StopBackgroundWorkersUseCase {
  Future<void> call();
}

/// Enqueues a periodic retry job for offline recovery / sync.
abstract class EnqueuePeriodicRetryUseCase {
  Future<void> call();
}
