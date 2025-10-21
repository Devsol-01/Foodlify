abstract class WorkManagerRepository {
  /// Initializes background executor/dispatcher once at app start.
  Future<void> initialize();

  /// Schedules a one-off background job identified by [taskId].
  Future<void> enqueueOneOff(
    String taskId, {
    Map<String, dynamic> input = const {},
    Duration? delay,
  });

  /// Schedules a periodic background job identified by [taskId].
  Future<void> enqueuePeriodic(
    String taskId, {
    Map<String, dynamic> input = const {},
    Duration? frequency,
  });

  /// Cancels a specific job by [taskId] or all jobs if null.
  Future<void> cancel({String? taskId});
}
