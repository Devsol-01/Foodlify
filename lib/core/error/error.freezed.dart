// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$FoodlifyException {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function() app,
    required TResult Function() unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function()? app,
    TResult? Function()? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function()? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$FoodlifyExceptionServer value) server,
    required TResult Function(_$FoodlifyExceptionNoInternet value) noInternet,
    required TResult Function(_$FoodlifyExceptionApp value) app,
    required TResult Function(_$FoodlifyExceptionUnknown value) unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$FoodlifyExceptionServer value)? server,
    TResult? Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult? Function(_$FoodlifyExceptionApp value)? app,
    TResult? Function(_$FoodlifyExceptionUnknown value)? unknown,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$FoodlifyExceptionServer value)? server,
    TResult Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult Function(_$FoodlifyExceptionApp value)? app,
    TResult Function(_$FoodlifyExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodlifyExceptionCopyWith<$Res> {
  factory $FoodlifyExceptionCopyWith(
          FoodlifyException value, $Res Function(FoodlifyException) then) =
      _$FoodlifyExceptionCopyWithImpl<$Res, FoodlifyException>;
}

/// @nodoc
class _$FoodlifyExceptionCopyWithImpl<$Res, $Val extends FoodlifyException>
    implements $FoodlifyExceptionCopyWith<$Res> {
  _$FoodlifyExceptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$$FoodlifyExceptionServerImplCopyWith<$Res> {
  factory _$$$FoodlifyExceptionServerImplCopyWith(
          _$$FoodlifyExceptionServerImpl value,
          $Res Function(_$$FoodlifyExceptionServerImpl) then) =
      __$$$FoodlifyExceptionServerImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$$FoodlifyExceptionServerImplCopyWithImpl<$Res>
    extends _$FoodlifyExceptionCopyWithImpl<$Res,
        _$$FoodlifyExceptionServerImpl>
    implements _$$$FoodlifyExceptionServerImplCopyWith<$Res> {
  __$$$FoodlifyExceptionServerImplCopyWithImpl(
      _$$FoodlifyExceptionServerImpl _value,
      $Res Function(_$$FoodlifyExceptionServerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$$FoodlifyExceptionServerImpl(
      null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$$FoodlifyExceptionServerImpl implements _$FoodlifyExceptionServer {
  const _$$FoodlifyExceptionServerImpl(this.message);

  @override
  final String message;

  @override
  String toString() {
    return 'FoodlifyException.server(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$FoodlifyExceptionServerImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$$FoodlifyExceptionServerImplCopyWith<_$$FoodlifyExceptionServerImpl>
      get copyWith => __$$$FoodlifyExceptionServerImplCopyWithImpl<
          _$$FoodlifyExceptionServerImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function() app,
    required TResult Function() unknown,
  }) {
    return server(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function()? app,
    TResult? Function()? unknown,
  }) {
    return server?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function()? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$FoodlifyExceptionServer value) server,
    required TResult Function(_$FoodlifyExceptionNoInternet value) noInternet,
    required TResult Function(_$FoodlifyExceptionApp value) app,
    required TResult Function(_$FoodlifyExceptionUnknown value) unknown,
  }) {
    return server(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$FoodlifyExceptionServer value)? server,
    TResult? Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult? Function(_$FoodlifyExceptionApp value)? app,
    TResult? Function(_$FoodlifyExceptionUnknown value)? unknown,
  }) {
    return server?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$FoodlifyExceptionServer value)? server,
    TResult Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult Function(_$FoodlifyExceptionApp value)? app,
    TResult Function(_$FoodlifyExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (server != null) {
      return server(this);
    }
    return orElse();
  }
}

abstract class _$FoodlifyExceptionServer implements FoodlifyException {
  const factory _$FoodlifyExceptionServer(final String message) =
      _$$FoodlifyExceptionServerImpl;

  String get message;
  @JsonKey(ignore: true)
  _$$$FoodlifyExceptionServerImplCopyWith<_$$FoodlifyExceptionServerImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$$FoodlifyExceptionNoInternetImplCopyWith<$Res> {
  factory _$$$FoodlifyExceptionNoInternetImplCopyWith(
          _$$FoodlifyExceptionNoInternetImpl value,
          $Res Function(_$$FoodlifyExceptionNoInternetImpl) then) =
      __$$$FoodlifyExceptionNoInternetImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$$FoodlifyExceptionNoInternetImplCopyWithImpl<$Res>
    extends _$FoodlifyExceptionCopyWithImpl<$Res,
        _$$FoodlifyExceptionNoInternetImpl>
    implements _$$$FoodlifyExceptionNoInternetImplCopyWith<$Res> {
  __$$$FoodlifyExceptionNoInternetImplCopyWithImpl(
      _$$FoodlifyExceptionNoInternetImpl _value,
      $Res Function(_$$FoodlifyExceptionNoInternetImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$$FoodlifyExceptionNoInternetImpl
    implements _$FoodlifyExceptionNoInternet {
  const _$$FoodlifyExceptionNoInternetImpl();

  @override
  String toString() {
    return 'FoodlifyException.noInternet()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$FoodlifyExceptionNoInternetImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function() app,
    required TResult Function() unknown,
  }) {
    return noInternet();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function()? app,
    TResult? Function()? unknown,
  }) {
    return noInternet?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function()? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (noInternet != null) {
      return noInternet();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$FoodlifyExceptionServer value) server,
    required TResult Function(_$FoodlifyExceptionNoInternet value) noInternet,
    required TResult Function(_$FoodlifyExceptionApp value) app,
    required TResult Function(_$FoodlifyExceptionUnknown value) unknown,
  }) {
    return noInternet(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$FoodlifyExceptionServer value)? server,
    TResult? Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult? Function(_$FoodlifyExceptionApp value)? app,
    TResult? Function(_$FoodlifyExceptionUnknown value)? unknown,
  }) {
    return noInternet?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$FoodlifyExceptionServer value)? server,
    TResult Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult Function(_$FoodlifyExceptionApp value)? app,
    TResult Function(_$FoodlifyExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (noInternet != null) {
      return noInternet(this);
    }
    return orElse();
  }
}

abstract class _$FoodlifyExceptionNoInternet implements FoodlifyException {
  const factory _$FoodlifyExceptionNoInternet() =
      _$$FoodlifyExceptionNoInternetImpl;
}

/// @nodoc
abstract class _$$$FoodlifyExceptionAppImplCopyWith<$Res> {
  factory _$$$FoodlifyExceptionAppImplCopyWith(
          _$$FoodlifyExceptionAppImpl value,
          $Res Function(_$$FoodlifyExceptionAppImpl) then) =
      __$$$FoodlifyExceptionAppImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$$FoodlifyExceptionAppImplCopyWithImpl<$Res>
    extends _$FoodlifyExceptionCopyWithImpl<$Res, _$$FoodlifyExceptionAppImpl>
    implements _$$$FoodlifyExceptionAppImplCopyWith<$Res> {
  __$$$FoodlifyExceptionAppImplCopyWithImpl(_$$FoodlifyExceptionAppImpl _value,
      $Res Function(_$$FoodlifyExceptionAppImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$$FoodlifyExceptionAppImpl implements _$FoodlifyExceptionApp {
  const _$$FoodlifyExceptionAppImpl();

  @override
  String toString() {
    return 'FoodlifyException.app()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$FoodlifyExceptionAppImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function() app,
    required TResult Function() unknown,
  }) {
    return app();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function()? app,
    TResult? Function()? unknown,
  }) {
    return app?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function()? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (app != null) {
      return app();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$FoodlifyExceptionServer value) server,
    required TResult Function(_$FoodlifyExceptionNoInternet value) noInternet,
    required TResult Function(_$FoodlifyExceptionApp value) app,
    required TResult Function(_$FoodlifyExceptionUnknown value) unknown,
  }) {
    return app(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$FoodlifyExceptionServer value)? server,
    TResult? Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult? Function(_$FoodlifyExceptionApp value)? app,
    TResult? Function(_$FoodlifyExceptionUnknown value)? unknown,
  }) {
    return app?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$FoodlifyExceptionServer value)? server,
    TResult Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult Function(_$FoodlifyExceptionApp value)? app,
    TResult Function(_$FoodlifyExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (app != null) {
      return app(this);
    }
    return orElse();
  }
}

abstract class _$FoodlifyExceptionApp implements FoodlifyException {
  const factory _$FoodlifyExceptionApp() = _$$FoodlifyExceptionAppImpl;
}

/// @nodoc
abstract class _$$$FoodlifyExceptionUnknownImplCopyWith<$Res> {
  factory _$$$FoodlifyExceptionUnknownImplCopyWith(
          _$$FoodlifyExceptionUnknownImpl value,
          $Res Function(_$$FoodlifyExceptionUnknownImpl) then) =
      __$$$FoodlifyExceptionUnknownImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$$FoodlifyExceptionUnknownImplCopyWithImpl<$Res>
    extends _$FoodlifyExceptionCopyWithImpl<$Res,
        _$$FoodlifyExceptionUnknownImpl>
    implements _$$$FoodlifyExceptionUnknownImplCopyWith<$Res> {
  __$$$FoodlifyExceptionUnknownImplCopyWithImpl(
      _$$FoodlifyExceptionUnknownImpl _value,
      $Res Function(_$$FoodlifyExceptionUnknownImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$$FoodlifyExceptionUnknownImpl implements _$FoodlifyExceptionUnknown {
  const _$$FoodlifyExceptionUnknownImpl();

  @override
  String toString() {
    return 'FoodlifyException.unknown()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$$FoodlifyExceptionUnknownImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(String message) server,
    required TResult Function() noInternet,
    required TResult Function() app,
    required TResult Function() unknown,
  }) {
    return unknown();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(String message)? server,
    TResult? Function()? noInternet,
    TResult? Function()? app,
    TResult? Function()? unknown,
  }) {
    return unknown?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(String message)? server,
    TResult Function()? noInternet,
    TResult Function()? app,
    TResult Function()? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_$FoodlifyExceptionServer value) server,
    required TResult Function(_$FoodlifyExceptionNoInternet value) noInternet,
    required TResult Function(_$FoodlifyExceptionApp value) app,
    required TResult Function(_$FoodlifyExceptionUnknown value) unknown,
  }) {
    return unknown(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_$FoodlifyExceptionServer value)? server,
    TResult? Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult? Function(_$FoodlifyExceptionApp value)? app,
    TResult? Function(_$FoodlifyExceptionUnknown value)? unknown,
  }) {
    return unknown?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_$FoodlifyExceptionServer value)? server,
    TResult Function(_$FoodlifyExceptionNoInternet value)? noInternet,
    TResult Function(_$FoodlifyExceptionApp value)? app,
    TResult Function(_$FoodlifyExceptionUnknown value)? unknown,
    required TResult orElse(),
  }) {
    if (unknown != null) {
      return unknown(this);
    }
    return orElse();
  }
}

abstract class _$FoodlifyExceptionUnknown implements FoodlifyException {
  const factory _$FoodlifyExceptionUnknown() = _$$FoodlifyExceptionUnknownImpl;
}
