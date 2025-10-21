import 'package:dartz/dartz.dart';

import '../../../../core/entities/failure.dart';

Either<ValueFailure<String>, String> validateUuid(String input) {
  final regex = RegExp(
    r'^[0-9a-fA-F]{8}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{12}$',
  );
  if (regex.hasMatch(input.trim())) {
    return right(input);
  } else {
    return left(
      ValueFailure.custom(failedValue: input, message: 'Invalid UUID format'),
    );
  }
}

Either<ValueFailure<String>, String> validateUrl(String input) {
  final regex = RegExp(
    r'^(https?:\/\/)?' // scheme
    r'([a-zA-Z0-9\-]+\.)+[a-zA-Z]{2,}' // domain
    r'(:\d+)?(\/.*)?$', // optional port + path
  );
  if (regex.hasMatch(input.trim())) {
    return right(input);
  } else {
    return left(
      ValueFailure.custom(failedValue: input, message: 'Invalid URL format'),
    );
  }
}

Either<ValueFailure<String>, String> validateSlug(String input) {
  final regex = RegExp(r'^[a-z0-9]+(?:-[a-z0-9]+)*$');
  if (regex.hasMatch(input.trim())) {
    return right(input);
  } else {
    return left(
      ValueFailure.custom(
        failedValue: input,
        message:
            'Invalid slug: only lowercase letters, numbers, and hyphens allowed',
      ),
    );
  }
}
