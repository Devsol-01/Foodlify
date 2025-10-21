import 'package:dartz/dartz.dart';

import '../../../../core/entities/failure.dart';

// Reuse your ValueFailure by adding general-purpose cases:
Either<ValueFailure<double>, double> validateLatitude(double input) {
  if (input >= -90 && input <= 90) return right(input);
  return left(
    ValueFailure.custom(failedValue: input, message: 'Invalid latitude'),
  );
}

Either<ValueFailure<double>, double> validateLongitude(double input) {
  if (input >= -180 && input <= 180) return right(input);
  return left(
    ValueFailure.custom(failedValue: input, message: 'Invalid longitude'),
  );
}

Either<ValueFailure<String>, String> validateNonEmptyMax(
  String input, {
  int max = 120,
  bool allowMultiline = false,
}) {
  if (input.trim().isEmpty) {
    return left(ValueFailure.empty(failedValue: input));
  }
  if (!allowMultiline && input.contains('\n')) {
    return left(ValueFailure.multiline(failedValue: input));
  }
  if (input.trim().length > max) {
    return left(ValueFailure.exceedingLength(failedValue: input, max: max));
  }
  return right(input.trim());
}

Either<ValueFailure<String>, String> validateIsoCountry2(String input) {
  final s = input.trim().toUpperCase();
  final ok = RegExp(r'^[A-Z]{2}$').hasMatch(s);
  return ok
      ? right(s)
      : left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Invalid ISO country code (alpha-2)',
          ),
        );
}

Either<ValueFailure<String>, String> validatePostalCode(String input) {
  // Keep loose: non-empty, <= 16; tighten per country later.
  final s = input.trim();
  if (s.isEmpty) return left(ValueFailure.empty(failedValue: input));
  if (s.length > 16) {
    return left(ValueFailure.exceedingLength(failedValue: input, max: 16));
  }
  return right(s);
}
