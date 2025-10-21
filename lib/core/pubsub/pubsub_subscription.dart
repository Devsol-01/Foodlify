/// Handle to an active subscription.
abstract class PubSubSubscription {
  /// Cancel the live stream (idempotent).
  Future<void> cancel();

  /// Acknowledge delivery of a message id (at-least-once semantics).
  Future<void> ack(String messageId);

  /// Negative acknowledgement (ask broker to redeliver later).
  Future<void> nack(String messageId, {Duration? delay});
}
