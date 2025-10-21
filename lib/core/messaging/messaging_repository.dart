import '../utils/result.dart';
import 'message_feedback_event.dart';
import 'feedback_outcome.dart';

abstract class MessagingRepository {
  Stream<MessageFeedbackEvent> feedbackStream();
  Future<Result<void>> startFeedbackStream();
  Future<void> stopFeedbackStream();

  Future<String?> getPushToken();
  Stream<String> onTokenRefresh();

  Future<void> ackFeedback(String messageId, FeedbackOutcome outcome);
}
