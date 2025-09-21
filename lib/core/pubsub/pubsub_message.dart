/// Transport-agnostic pub/sub message envelope.
class PubSubMessage {
  final String id;                 // unique message id from broker
  final String? key;               // partition key / ordering key (optional)
  final Map<String, String> attrs; // headers/attributes (e.g., type, content-type)
  final List<int> data;            // raw bytes payload (UTF-8 JSON in our case)
  final DateTime publishedAt;

  const PubSubMessage({
    required this.id,
    this.key,
    this.attrs = const {},
    required this.data,
    required this.publishedAt,
  });
}