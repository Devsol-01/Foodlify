import '../utils/result.dart';
import '../pubsub/pubsub_topic.dart';
import 'chat_message.dart';

/// Chat-level abstraction built on top of PubSubRepository.
abstract class ChatRepository {
  /// Topic for a given conversation or user (routing policy lives here).
  PubSubTopic topicFor({required String conversationId, String? userId});

  /// Start a live stream of decoded chat messages from the topic.
  /// The underlying impl handles subscribe, decode, and reconnection.
  Stream<ChatMessage> streamMessages(PubSubTopic topic);

  /// Send a chat message (encodes payload and publishes to topic).
  Future<Result<String>> send(PubSubTopic topic, ChatMessage message);

  /// Ack or Nack by message id (delegates to underlying subscription).
  Future<void> ack(String messageId);
  Future<void> nack(String messageId, {Duration? delay});

  /// Signal typing indicator for a role.
  Future<void> typing(
    PubSubTopic topic, {
    required String conversationId,
    required String actorId,
    required bool isTyping,
  });
}
