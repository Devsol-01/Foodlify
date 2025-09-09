import 'package:dartz/dartz.dart';
import 'failure.dart';
// import 'package:kt_dart/kt.dart';


Either<ValueFailure<String>, String> validateEmailAddress(String input) {
  const emailRegex =
      r"""^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$"""; // use this regex
  if (RegExp(emailRegex).hasMatch(input)) {
    return right(input);
  } else {
    return left(ValueFailure.invalidEmail(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validatePassword(String input) {
  return input.length >= 6
      ? right(input)
      : left(ValueFailure.shortPassword(failedValue: input));
}

Either<ValueFailure<String>, String> validateOtp(String input) {
  final otpRegex = RegExp(r'^\d{6}\$');
  if (otpRegex.hasMatch(input)) {
    return right(input);
  } else {
    return left(ValueFailure.invalidEmail(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validateToken(String input) {
  if (input.isNotEmpty && input.length <= 8) {
    return right(input);
  } else {
    return left(ValueFailure.exceedingLength(failedValue: input, max: 8));
  }
}

Either<ValueFailure<String>, String> validateMobileNumber(String input) {
  final mobileRegex = RegExp(r'^\+?[0-9]{10,15}$'); // supports +234... or local
  if (mobileRegex.hasMatch(input)) {
    return right(input);
  } else {
    return left(ValueFailure.invalidPhoneNumber(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validateBvn(String input) {
  final bvnRegex =
      RegExp(r'^\d{11}$'); // only digits, exactly 11; // exactly 11 digits
  if (bvnRegex.hasMatch(input)) {
    return right(input);
  } else {
    return left(ValueFailure.invalidBvn(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validateDateOfBirth(String input) {
  final dateRegex = RegExp(r'^\d{4}-\d{2}-\d{2}$');
  if (dateRegex.hasMatch(input)) {
    return right(input);
  } else {
    return left(ValueFailure.invalidDate(failedValue: input));
  }
}

Either<ValueFailure<String>, String> validateSingleLine(String input) {
  if (input.contains('\n')) {
    return left(ValueFailure.multiline(failedValue: input));
  } else if (input.trim().isEmpty) {
    return left(ValueFailure.empty(failedValue: input));
  } else {
    return right(input);
  }
}


Either<ValueFailure<String>, String> validateMaxStringLength(
    String input, int maxLength) {
  return input.length <= maxLength
      ? right(input)
      : left(ValueFailure.exceedingLength(
    failedValue: input,
    max: maxLength,
  ));
}

/// Basic not-empty validator
Either<ValueFailure<String>, String> validateStringNotEmpty(String input) {
  return input.trim().isEmpty
      ? left(ValueFailure.empty(failedValue: input))
      : right(input);
}

/// Not-empty validator with custom error message
Either<ValueFailure<String>, String> validateRequiredString(
    String input, {
      required String message,
    }) {
  return input.trim().isEmpty
      ? left(ValueFailure.custom(
    failedValue: input,
    message: message,
  ))
      : right(input);
}



Either<ValueFailure<String>, String> validateRegex(
    String input, String pattern, {required String message}
    ) {
  final re = RegExp(pattern);
  if (!re.hasMatch(input)) {
    return left(ValueFailure.custom(failedValue: input, message: message));
  }
  return right(input);
}