import '../utils/result.dart';
import 'pubsub_topic.dart';
import 'pubsub_message.dart';
import 'pubsub_subscription.dart';

/// Transport-agnostic Pub/Sub client (WebSocket, MQTT, FCM data, etc.).
abstract class PubSubRepository {
  /// Connect to the broker; should be idempotent and resilient.
  Future<Result<void>> connect();

  /// Disconnect gracefully.
  Future<void> disconnect();

  /// Subscribe to a topic and receive a broadcast stream of messages.
  Future<Result<PubSubSubscription>> subscribe(PubSubTopic topic);

  /// Outbound publish (optional for chat send).
  Future<Result<void>> publish(PubSubTopic topic, PubSubMessage message);

  /// Stream of connection state changes (connected/disconnected/retrying).
  Stream<String> connectionState(); // "connected" | "disconnected" | "retrying"
}
