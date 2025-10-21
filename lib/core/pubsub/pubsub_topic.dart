/// Canonical topic naming for chat streams (multi-tenant safe).
class PubSubTopic {
  final String name; // e.g., "chat/user/{userId}" or "chat/convo/{id}"
  const PubSubTopic(this.name);

  @override
  String toString() => name;
}
