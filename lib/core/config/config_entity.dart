class ConfigEntity {
  final Map<String, bool> features;
  final Map<String, dynamic> ads;
  final int retryBackoffMs;

  const ConfigEntity({
    required this.features,
    required this.ads,
    required this.retryBackoffMs,
  });

  bool featureEnabled(String key) => features[key] == true;
}
