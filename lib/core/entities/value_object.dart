import 'package:dartz/dartz.dart';
import 'errors.dart';
import 'failure.dart';

abstract class ValueObject<T> {
  const ValueObject();

  Either<ValueFailure<T>, T> get value;

  T getOrCrash() {
    return value.fold((f) => throw UnexpectedValueError(f), id);
  }

  T getOrElse(T dflt) => value.getOrElse(() => dflt);

  Either<ValueFailure<dynamic>, Unit> get failureOrUnit =>
      value.fold(left, (r) => right(unit));

  bool isValid() => value.isRight();

  @override
  bool operator ==(Object o) =>
      identical(this, o) || (o is ValueObject<T> && o.value == value);

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => 'Value($value)';
}
