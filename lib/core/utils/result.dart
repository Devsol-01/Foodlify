sealed class Result<T> {
  const Result();
  bool get isOk => this is Ok<T>;
  bool get isErr => this is Err<T>;

  T unwrap() => (this as Ok<T>).value;
  Err<T> unwrapErr() => this as Err<T>;
}

class Ok<T> extends Result<T> {
  final T value;
  const Ok(this.value);
}

class Err<T> extends Result<T> {
  final Object error;
  final StackTrace? stack;
  const Err(this.error, {this.stack});
}
