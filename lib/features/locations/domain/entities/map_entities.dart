// lib/features/locations/domain/entities/map_entities.dart
import 'map_value_objects.dart';

/// Represents a physical address with validated value objects.
class AddressEntity {
  final AddressLine line1;
  final AddressLine? line2;
  final CityName city;
  final StateName state;
  final CountryCode2 countryCode;
  final PostalCode postalCode;
  final GeoPointVO location;

  const AddressEntity({
    required this.line1,
    this.line2,
    required this.city,
    required this.state,
    required this.countryCode,
    required this.postalCode,
    required this.location,
  });

  /// Crash-only display (safe if all VO are valid).
  String get fullAddress => [
    line1.getOrCrash(),
    if (line2 != null && line2!.isValid()) line2!.getOrCrash(),
    city.getOrCrash(),
    state.getOrCrash(),
    countryCode.getOrCrash(),
  ].where((s) => s.trim().isNotEmpty).join(', ');

  /// Safe display (returns null if any required VO invalid).
  String? tryFullAddress() {
    if (!line1.isValid() ||
        !city.isValid() ||
        !state.isValid() ||
        !countryCode.isValid()) {
      return null;
    }
    final parts = <String>[
      line1.getOrCrash(),
      if (line2 != null && line2!.isValid()) line2!.getOrCrash(),
      city.getOrCrash(),
      state.getOrCrash(),
      countryCode.getOrCrash(),
    ];
    return parts.join(', ');
  }
}

/// Represents a saved place (e.g., Home, Work, Guest).
class SavedPlace {
  final String id; // DB identity (uuid)
  final PlaceLabel label; // "Home", "Work", "Guest"
  final AddressEntity address;
  final bool isDefault;

  const SavedPlace({
    required this.id,
    required this.label,
    required this.address,
    this.isDefault = false,
  });
}

/// Represents a user’s address book.
class UserAddressBook {
  final String userId; // "guest_<uuid>" or real user id
  final List<SavedPlace> places;
  final SavedPlace? current;

  const UserAddressBook({
    required this.userId,
    this.places = const [],
    this.current,
  });

  /// If no `current`, fall back to the first default place (if any).
  SavedPlace? get effectiveCurrent {
    if (current != null) return current;
    for (final p in places) {
      if (p.isDefault) return p;
    }
    return null;
  }
}
