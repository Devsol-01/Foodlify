import 'package:dartz/dartz.dart';
import 'product_validation.dart';
import '../../../../core/entities/failure.dart';
import '../../../../core/entities/value_object.dart';
import '../../../../core/entities/value_validators.dart';

/// Identity
class ProductId extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory ProductId(String input) => ProductId._(validateUuid(input));
  const ProductId._(this.value);
}

class VendorId extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory VendorId(String input) => VendorId._(validateUuid(input));
  const VendorId._(this.value);
}

/// Money in minor units (kobo)
class Money extends ValueObject<int> {
  final String currency; // e.g. NGN, USD
  @override
  final Either<ValueFailure<int>, int> value;

  factory Money(String currency, int minor) {
    if (minor < 0) {
      return Money._(
        currency,
        left(
          ValueFailure.custom(
            failedValue: minor,
            message: 'Money must be >= 0',
          ),
        ),
      );
    }
    return Money._(currency, right(minor));
  }

  const Money._(this.currency, this.value);
}

/// Percent (0–100)
class Percent extends ValueObject<int> {
  @override
  final Either<ValueFailure<int>, int> value;
  factory Percent(int input) {
    if (input < 0 || input > 100) {
      return Percent._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Percent must be 0–100',
          ),
        ),
      );
    }
    return Percent._(right(input));
  }
  const Percent._(this.value);
}

/// Rating (0.0–5.0)
class Rating extends ValueObject<double> {
  @override
  final Either<ValueFailure<double>, double> value;
  factory Rating(double input) {
    if (input < 0 || input > 5) {
      return Rating._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Rating must be 0–5',
          ),
        ),
      );
    }
    return Rating._(right(input));
  }
  const Rating._(this.value);
}

/// Distance in km
class DistanceKm extends ValueObject<double> {
  @override
  final Either<ValueFailure<double>, double> value;
  factory DistanceKm(double input) => DistanceKm._(
    input < 0
        ? left(
            ValueFailure.custom(
              failedValue: input,
              message: 'Distance must be positive',
            ),
          )
        : right(input),
  );
  const DistanceKm._(this.value);
}

/// ETA in minutes
class EtaMinutes extends ValueObject<int> {
  @override
  final Either<ValueFailure<int>, int> value;
  factory EtaMinutes(int input) => EtaMinutes._(
    input < 0
        ? left(
            ValueFailure.custom(
              failedValue: input,
              message: 'ETA must be >= 0',
            ),
          )
        : right(input),
  );
  const EtaMinutes._(this.value);
}

/// Image URL
class ImageUrl extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory ImageUrl(String input) => ImageUrl._(validateUrl(input));
  const ImageUrl._(this.value);
}

/// Search query
class QueryText extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory QueryText(String input) => QueryText._(
    validateMaxStringLength(input.trim(), 80).flatMap(validateStringNotEmpty),
  );
  const QueryText._(this.value);
}

/// Cursor for pagination
class Cursor extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory Cursor(String input) => Cursor._(validateStringNotEmpty(input));
  const Cursor._(this.value);
}

class CategoryName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory CategoryName(String input) => CategoryName._(
    validateMaxStringLength(input.trim(), 40).flatMap(validateStringNotEmpty),
  );
  const CategoryName._(this.value);
}

/// Tag (e.g., "Pizza", "Vegan", "Discounts")
class TagName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory TagName(String input) => TagName._(
    validateMaxStringLength(input.trim(), 30).flatMap(validateStringNotEmpty),
  );
  const TagName._(this.value);
}

/// Collection token (machine-friendly key for grouping vendors/items)
/// Example: "grocery", "restaurant", "fast_food"
class CollectionToken extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory CollectionToken(String input) =>
      CollectionToken._(validateSlug(input)); // you can add custom validator
  const CollectionToken._(this.value);
}
