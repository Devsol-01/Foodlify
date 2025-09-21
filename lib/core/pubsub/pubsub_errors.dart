/// Errors that can occur in pub/sub transport.
class PubSubError implements Exception {
  final String code;       // e.g., "connect_failed", "unauthorized", "stream_closed"
  final String message;
  final Object? cause;
  final StackTrace? stack;
  const PubSubError(this.code, this.message, {this.cause, this.stack});

  @override
  String toString() => 'PubSubError($code, $message)';
}