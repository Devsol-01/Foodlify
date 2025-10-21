abstract class MessageFeedbackEvent {
  final String messageId;
  const MessageFeedbackEvent(this.messageId);
}

class MessageDelivered extends MessageFeedbackEvent {
  const MessageDelivered(String messageId) : super(messageId);
}

class MessageOpened extends MessageFeedbackEvent {
  final String? campaignId;
  const MessageOpened(String messageId, {this.campaignId}) : super(messageId);
}

class NotificationActionTapped extends MessageFeedbackEvent {
  final String actionKey;
  const NotificationActionTapped(String messageId, this.actionKey)
    : super(messageId);
}

class PermissionChanged extends MessageFeedbackEvent {
  final String permission; // "push" | "location"
  final bool granted;
  const PermissionChanged(this.permission, this.granted) : super('_permission');
}

class TokenRefreshed extends MessageFeedbackEvent {
  final String token;
  const TokenRefreshed(this.token) : super('_token');
}
