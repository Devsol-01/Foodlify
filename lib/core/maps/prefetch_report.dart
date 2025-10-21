class PrefetchError {
  final String code;
  final String message;
  const PrefetchError(this.code, this.message);
}

class PrefetchReport {
  final int tilesRequested;
  final int tilesCached;
  final int durationMs;
  final List<PrefetchError> errors;

  const PrefetchReport({
    required this.tilesRequested,
    required this.tilesCached,
    required this.durationMs,
    this.errors = const [],
  });

  bool get isPartial => errors.isNotEmpty && tilesCached > 0;
  bool get isSuccess => errors.isEmpty && tilesCached >= tilesRequested;
}
