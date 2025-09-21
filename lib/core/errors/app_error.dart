abstract class AppError {
  final String code;
  final String message;
  final Object? cause;
  final StackTrace? stack;

  const AppError(this.code, this.message, {this.cause, this.stack});
}

class NetworkError extends AppError {
  const NetworkError(String message, {Object? cause, StackTrace? stack})
      : super('network_error', message, cause: cause, stack: stack);
}

class PermissionError extends AppError {
  const PermissionError(String message, {Object? cause, StackTrace? stack})
      : super('permission_error', message, cause: cause, stack: stack);
}

class MapInitError extends AppError {
  const MapInitError(String message, {Object? cause, StackTrace? stack})
      : super('map_init_error', message, cause: cause, stack: stack);
}

class PrefetchErrorE extends AppError {
  const PrefetchErrorE(String message, {Object? cause, StackTrace? stack})
      : super('prefetch_error', message, cause: cause, stack: stack);
}

class ConfigError extends AppError {
  const ConfigError(String message, {Object? cause, StackTrace? stack})
      : super('config_error', message, cause: cause, stack: stack);
}