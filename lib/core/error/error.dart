import 'package:freezed_annotation/freezed_annotation.dart';
part 'error.freezed.dart';

@freezed
class FoodlifyException with _$FoodlifyException implements Exception {
  /// thrown when there is a problem with the server
  const factory FoodlifyException.server(String message) =
      _$FoodlifyExceptionServer;

  /// thrown when there is no internet
  const factory FoodlifyException.noInternet() = _$FoodlifyExceptionNoInternet;

  /// thrown when there is a problem with the app
  const factory FoodlifyException.app() = _$FoodlifyExceptionApp;

  /// thrown when the error is unknown
  const factory FoodlifyException.unknown() = _$FoodlifyExceptionUnknown;
}
