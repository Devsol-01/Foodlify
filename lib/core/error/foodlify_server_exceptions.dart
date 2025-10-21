// lib/core/error/exceptions.dart
class NetworkException implements Exception {
  final String? message;
  NetworkException([this.message]);
  @override
  String toString() => 'NetworkException($message)';
}

class TimeoutNetworkException implements Exception {
  final String? message;
  TimeoutNetworkException([this.message]);
  @override
  String toString() => 'TimeoutNetworkException($message)';
}

class UnauthorizedException implements Exception {
  final String? message;
  UnauthorizedException([this.message]);
  @override
  String toString() => 'UnauthorizedException($message)';
}

class ServerException implements Exception {
  final int? statusCode;
  final String? message;
  ServerException({this.statusCode, this.message});
  @override
  String toString() => 'ServerException($statusCode, $message)';
}

class CacheException implements Exception {
  final String? message;
  CacheException([this.message]);
  @override
  String toString() => 'CacheException($message)';
}
