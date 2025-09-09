// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FoodlifyException {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodlifyException);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FoodlifyException()';
}


}

/// @nodoc
class $FoodlifyExceptionCopyWith<$Res>  {
$FoodlifyExceptionCopyWith(FoodlifyException _, $Res Function(FoodlifyException) __);
}


/// Adds pattern-matching-related methods to [FoodlifyException].
extension FoodlifyExceptionPatterns on FoodlifyException {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _$FoodlifyExceptionServer value)?  server,TResult Function( _$FoodlifyExceptionNoInternet value)?  noInternet,TResult Function( _$FoodlifyExceptionApp value)?  app,TResult Function( _$FoodlifyExceptionUnknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _$FoodlifyExceptionServer() when server != null:
return server(_that);case _$FoodlifyExceptionNoInternet() when noInternet != null:
return noInternet(_that);case _$FoodlifyExceptionApp() when app != null:
return app(_that);case _$FoodlifyExceptionUnknown() when unknown != null:
return unknown(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _$FoodlifyExceptionServer value)  server,required TResult Function( _$FoodlifyExceptionNoInternet value)  noInternet,required TResult Function( _$FoodlifyExceptionApp value)  app,required TResult Function( _$FoodlifyExceptionUnknown value)  unknown,}){
final _that = this;
switch (_that) {
case _$FoodlifyExceptionServer():
return server(_that);case _$FoodlifyExceptionNoInternet():
return noInternet(_that);case _$FoodlifyExceptionApp():
return app(_that);case _$FoodlifyExceptionUnknown():
return unknown(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _$FoodlifyExceptionServer value)?  server,TResult? Function( _$FoodlifyExceptionNoInternet value)?  noInternet,TResult? Function( _$FoodlifyExceptionApp value)?  app,TResult? Function( _$FoodlifyExceptionUnknown value)?  unknown,}){
final _that = this;
switch (_that) {
case _$FoodlifyExceptionServer() when server != null:
return server(_that);case _$FoodlifyExceptionNoInternet() when noInternet != null:
return noInternet(_that);case _$FoodlifyExceptionApp() when app != null:
return app(_that);case _$FoodlifyExceptionUnknown() when unknown != null:
return unknown(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  server,TResult Function()?  noInternet,TResult Function()?  app,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _$FoodlifyExceptionServer() when server != null:
return server(_that.message);case _$FoodlifyExceptionNoInternet() when noInternet != null:
return noInternet();case _$FoodlifyExceptionApp() when app != null:
return app();case _$FoodlifyExceptionUnknown() when unknown != null:
return unknown();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  server,required TResult Function()  noInternet,required TResult Function()  app,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case _$FoodlifyExceptionServer():
return server(_that.message);case _$FoodlifyExceptionNoInternet():
return noInternet();case _$FoodlifyExceptionApp():
return app();case _$FoodlifyExceptionUnknown():
return unknown();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  server,TResult? Function()?  noInternet,TResult? Function()?  app,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case _$FoodlifyExceptionServer() when server != null:
return server(_that.message);case _$FoodlifyExceptionNoInternet() when noInternet != null:
return noInternet();case _$FoodlifyExceptionApp() when app != null:
return app();case _$FoodlifyExceptionUnknown() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc


class _$FoodlifyExceptionServer implements FoodlifyException {
  const _$FoodlifyExceptionServer(this.message);
  

 final  String message;

/// Create a copy of FoodlifyException
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$$FoodlifyExceptionServerCopyWith<_$FoodlifyExceptionServer> get copyWith => __$$FoodlifyExceptionServerCopyWithImpl<_$FoodlifyExceptionServer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _$FoodlifyExceptionServer&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'FoodlifyException.server(message: $message)';
}


}

/// @nodoc
abstract mixin class _$$FoodlifyExceptionServerCopyWith<$Res> implements $FoodlifyExceptionCopyWith<$Res> {
  factory _$$FoodlifyExceptionServerCopyWith(_$FoodlifyExceptionServer value, $Res Function(_$FoodlifyExceptionServer) _then) = __$$FoodlifyExceptionServerCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$$FoodlifyExceptionServerCopyWithImpl<$Res>
    implements _$$FoodlifyExceptionServerCopyWith<$Res> {
  __$$FoodlifyExceptionServerCopyWithImpl(this._self, this._then);

  final _$FoodlifyExceptionServer _self;
  final $Res Function(_$FoodlifyExceptionServer) _then;

/// Create a copy of FoodlifyException
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_$FoodlifyExceptionServer(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _$FoodlifyExceptionNoInternet implements FoodlifyException {
  const _$FoodlifyExceptionNoInternet();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _$FoodlifyExceptionNoInternet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FoodlifyException.noInternet()';
}


}




/// @nodoc


class _$FoodlifyExceptionApp implements FoodlifyException {
  const _$FoodlifyExceptionApp();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _$FoodlifyExceptionApp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FoodlifyException.app()';
}


}




/// @nodoc


class _$FoodlifyExceptionUnknown implements FoodlifyException {
  const _$FoodlifyExceptionUnknown();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _$FoodlifyExceptionUnknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FoodlifyException.unknown()';
}


}




// dart format on
