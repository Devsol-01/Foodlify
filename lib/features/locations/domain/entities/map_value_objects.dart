import 'package:dartz/dartz.dart';

import '../../../../core/entities/failure.dart';
import '../../../../core/entities/value_object.dart';
import '../../../../core/entities/value_validators.dart';

/// Latitude VO (-90 to 90)
class Latitude extends ValueObject<double> {
  @override
  final Either<ValueFailure<double>, double> value;

  factory Latitude(double input) {
    if (input < -90 || input > 90) {
      return Latitude._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Latitude must be between -90 and 90',
          ),
        ),
      );
    }
    return Latitude._(right(input));
  }

  const Latitude._(this.value);
}

/// Longitude VO (-180 to 180)
class Longitude extends ValueObject<double> {
  @override
  final Either<ValueFailure<double>, double> value;

  factory Longitude(double input) {
    if (input < -180 || input > 180) {
      return Longitude._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Longitude must be between -180 and 180',
          ),
        ),
      );
    }
    return Longitude._(right(input));
  }

  const Longitude._(this.value);
}

/// Address Line
class AddressLine extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory AddressLine(String input) => AddressLine._(
    validateRequiredString(input, message: 'Address line required'),
  );

  const AddressLine._(this.value);
}

/// City
class CityName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory CityName(String input) =>
      CityName._(validateRequiredString(input, message: 'City required'));

  const CityName._(this.value);
}

/// State
class StateName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory StateName(String input) =>
      StateName._(validateRequiredString(input, message: 'State required'));

  const StateName._(this.value);
}

/// Postal Code
class PostalCode extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory PostalCode(String input) => PostalCode._(
    validateRequiredString(input, message: 'Postal code required'),
  );

  const PostalCode._(this.value);
}

/// Country Code (ISO Alpha-2)
class CountryCode2 extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory CountryCode2(String input) {
    final normalized = input.toUpperCase();
    if (normalized.length != 2) {
      return CountryCode2._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Country code must be ISO Alpha-2',
          ),
        ),
      );
    }
    return CountryCode2._(right(normalized));
  }

  const CountryCode2._(this.value);
}

/// Place Label ("Home", "Work", "Guest")
class PlaceLabel extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory PlaceLabel(String input) =>
      PlaceLabel._(validateRequiredString(input, message: 'Label required'));

  const PlaceLabel._(this.value);
}

/// GeoPoint (lat/lng pair)
class GeoPointVO extends ValueObject<Tuple2<Latitude, Longitude>> {
  @override
  final Either<
    ValueFailure<Tuple2<Latitude, Longitude>>,
    Tuple2<Latitude, Longitude>
  >
  value;

  factory GeoPointVO({required Latitude lat, required Longitude lng}) {
    if (!lat.isValid() || !lng.isValid()) {
      return GeoPointVO._(
        left(
          ValueFailure.custom(
            failedValue: Tuple2(lat, lng),
            message: 'Invalid GeoPoint: latitude or longitude out of range',
          ),
        ),
      );
    }
    return GeoPointVO._(right(Tuple2(lat, lng)));
  }

  const GeoPointVO._(this.value);

  /// Crash-only getters
  double get latOrCrash => value.fold(
    (_) => throw Exception('Invalid latitude'),
    (pair) => pair.value1.getOrCrash(),
  );

  double get lngOrCrash => value.fold(
    (_) => throw Exception('Invalid longitude'),
    (pair) => pair.value2.getOrCrash(),
  );
}

/// Accuracy (meters). Optional in entities, but VO ensures non-negative.
class AccuracyMeters extends ValueObject<double> {
  @override
  final Either<ValueFailure<double>, double> value;
  factory AccuracyMeters(double input) {
    if (input < 0) {
      return AccuracyMeters._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Accuracy cannot be negative',
          ),
        ),
      );
    }
    return AccuracyMeters._(right(input));
  }
  const AccuracyMeters._(this.value);
}
