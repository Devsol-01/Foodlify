import 'failure.dart';

class UnexpectedValueError extends Error {
  final ValueFailure valueFailure;

  UnexpectedValueError(this.valueFailure);

  @override
  String toString() =>
      'Encountered a ValueFailure at an unrecoverable point. Failure was: $valueFailure';
}
