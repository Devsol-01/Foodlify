import 'package:freezed_annotation/freezed_annotation.dart';

part 'location_failure.freezed.dart';

@freezed
class LocationFailure with _$LocationFailure {
  // Permissions & services
  const factory LocationFailure.permissionDenied() = PermissionDenied;
  const factory LocationFailure.permissionPermanentlyDenied() =
      PermissionPermanentlyDenied;
  const factory LocationFailure.serviceDisabled() = ServiceDisabled;

  // Runtime errors
  const factory LocationFailure.timeout() = Timeout;
  const factory LocationFailure.positionUnavailable() = PositionUnavailable;
  const factory LocationFailure.networkError() = LocationNetworkError;

  // Geocoding / reverse-geocoding specific
  const factory LocationFailure.geocodingFailed({String? message}) =
      GeocodingFailed;

  // Unknown
  const factory LocationFailure.unknown({String? message}) =
      UnknownLocationFailure;
}

extension LocationFailureX on LocationFailure {
  String message() => when(
    permissionDenied: () => 'Location permission denied.',
    permissionPermanentlyDenied: () =>
        'Location permission permanently denied. Enable it in Settings.',
    serviceDisabled: () => 'Location services are turned off.',
    timeout: () => 'Getting your location took too long.',
    positionUnavailable: () => 'Couldn’t determine your position.',
    networkError: () => 'Network error while fetching location.',
    geocodingFailed: (m) => m ?? 'Couldn’t resolve address for this location.',
    unknown: (m) => m ?? 'Unknown location error.',
  );
}
