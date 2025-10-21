import '../../core/utils/result.dart';
import '../../core/chat/chat_message.dart';

/// Starts the live chat listener for a conversation (subscribe + stream decode).
abstract class StartRealtimeChatListenerUseCase {
  /// Returns Ok<void> if subscription is established; messages flow via repository stream.
  Future<Result<void>> call({required String conversationId, String? userId});
}

/// Publishes a new chat message to the conversation topic.
abstract class SendChatMessageUseCase {
  /// Returns the app/broker message id on success.
  Future<Result<String>> call(ChatMessage message);
}

/// Acknowledges a received message so it won't be redelivered.
abstract class AckChatMessageUseCase {
  Future<void> call(String messageId);
}

abstract class SubscribeToChatTopicUseCase {
  Future<Result<void>> call({required String conversationId, String? userId});
}

abstract class UnsubscribeFromChatTopicUseCase {
  Future<void> call({required String conversationId});
}

abstract class PublishTypingIndicatorUseCase {
  Future<void> call({
    required String conversationId,
    required String actorId,
    required bool isTyping,
  });
}

abstract class ReconnectPubSubUseCase {
  Future<Result<void>> call();
}
