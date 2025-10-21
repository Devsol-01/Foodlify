import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_failure.freezed.dart';

@freezed
class ProductFailure with _$ProductFailure {
  const factory ProductFailure.server() = _Server;
  const factory ProductFailure.network() = _Network;
  const factory ProductFailure.unauthorized() = _Unauthorized;
  const factory ProductFailure.invalidCursor() = _InvalidCursor;
  const factory ProductFailure.notFound() = _NotFound;
  const factory ProductFailure.cache() = _Cache;
  const factory ProductFailure.unknown() = _Unknown;
}
