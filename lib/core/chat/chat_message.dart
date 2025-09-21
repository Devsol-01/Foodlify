import 'chat_role.dart';

/// Canonical chat message after decoding a PubSubMessage.
class ChatMessage {
  final String id;           // message id (broker or app-assigned)
  final String conversationId;
  final ChatRole role;
  final String text;         // normalized text; rich parts can be in metadata
  final Map<String, dynamic> metadata; // e.g., suggestions, attachments, status
  final DateTime createdAt;

  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.role,
    required this.text,
    this.metadata = const {},
    required this.createdAt,
  });
}