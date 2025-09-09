// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'location_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LocationFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure()';
}


}

/// @nodoc
class $LocationFailureCopyWith<$Res>  {
$LocationFailureCopyWith(LocationFailure _, $Res Function(LocationFailure) __);
}


/// Adds pattern-matching-related methods to [LocationFailure].
extension LocationFailurePatterns on LocationFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PermissionDenied value)?  permissionDenied,TResult Function( PermissionPermanentlyDenied value)?  permissionPermanentlyDenied,TResult Function( ServiceDisabled value)?  serviceDisabled,TResult Function( Timeout value)?  timeout,TResult Function( PositionUnavailable value)?  positionUnavailable,TResult Function( LocationNetworkError value)?  networkError,TResult Function( GeocodingFailed value)?  geocodingFailed,TResult Function( UnknownLocationFailure value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PermissionDenied() when permissionDenied != null:
return permissionDenied(_that);case PermissionPermanentlyDenied() when permissionPermanentlyDenied != null:
return permissionPermanentlyDenied(_that);case ServiceDisabled() when serviceDisabled != null:
return serviceDisabled(_that);case Timeout() when timeout != null:
return timeout(_that);case PositionUnavailable() when positionUnavailable != null:
return positionUnavailable(_that);case LocationNetworkError() when networkError != null:
return networkError(_that);case GeocodingFailed() when geocodingFailed != null:
return geocodingFailed(_that);case UnknownLocationFailure() when unknown != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PermissionDenied value)  permissionDenied,required TResult Function( PermissionPermanentlyDenied value)  permissionPermanentlyDenied,required TResult Function( ServiceDisabled value)  serviceDisabled,required TResult Function( Timeout value)  timeout,required TResult Function( PositionUnavailable value)  positionUnavailable,required TResult Function( LocationNetworkError value)  networkError,required TResult Function( GeocodingFailed value)  geocodingFailed,required TResult Function( UnknownLocationFailure value)  unknown,}){
final _that = this;
switch (_that) {
case PermissionDenied():
return permissionDenied(_that);case PermissionPermanentlyDenied():
return permissionPermanentlyDenied(_that);case ServiceDisabled():
return serviceDisabled(_that);case Timeout():
return timeout(_that);case PositionUnavailable():
return positionUnavailable(_that);case LocationNetworkError():
return networkError(_that);case GeocodingFailed():
return geocodingFailed(_that);case UnknownLocationFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PermissionDenied value)?  permissionDenied,TResult? Function( PermissionPermanentlyDenied value)?  permissionPermanentlyDenied,TResult? Function( ServiceDisabled value)?  serviceDisabled,TResult? Function( Timeout value)?  timeout,TResult? Function( PositionUnavailable value)?  positionUnavailable,TResult? Function( LocationNetworkError value)?  networkError,TResult? Function( GeocodingFailed value)?  geocodingFailed,TResult? Function( UnknownLocationFailure value)?  unknown,}){
final _that = this;
switch (_that) {
case PermissionDenied() when permissionDenied != null:
return permissionDenied(_that);case PermissionPermanentlyDenied() when permissionPermanentlyDenied != null:
return permissionPermanentlyDenied(_that);case ServiceDisabled() when serviceDisabled != null:
return serviceDisabled(_that);case Timeout() when timeout != null:
return timeout(_that);case PositionUnavailable() when positionUnavailable != null:
return positionUnavailable(_that);case LocationNetworkError() when networkError != null:
return networkError(_that);case GeocodingFailed() when geocodingFailed != null:
return geocodingFailed(_that);case UnknownLocationFailure() when unknown != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  permissionDenied,TResult Function()?  permissionPermanentlyDenied,TResult Function()?  serviceDisabled,TResult Function()?  timeout,TResult Function()?  positionUnavailable,TResult Function()?  networkError,TResult Function( String? message)?  geocodingFailed,TResult Function( String? message)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PermissionDenied() when permissionDenied != null:
return permissionDenied();case PermissionPermanentlyDenied() when permissionPermanentlyDenied != null:
return permissionPermanentlyDenied();case ServiceDisabled() when serviceDisabled != null:
return serviceDisabled();case Timeout() when timeout != null:
return timeout();case PositionUnavailable() when positionUnavailable != null:
return positionUnavailable();case LocationNetworkError() when networkError != null:
return networkError();case GeocodingFailed() when geocodingFailed != null:
return geocodingFailed(_that.message);case UnknownLocationFailure() when unknown != null:
return unknown(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  permissionDenied,required TResult Function()  permissionPermanentlyDenied,required TResult Function()  serviceDisabled,required TResult Function()  timeout,required TResult Function()  positionUnavailable,required TResult Function()  networkError,required TResult Function( String? message)  geocodingFailed,required TResult Function( String? message)  unknown,}) {final _that = this;
switch (_that) {
case PermissionDenied():
return permissionDenied();case PermissionPermanentlyDenied():
return permissionPermanentlyDenied();case ServiceDisabled():
return serviceDisabled();case Timeout():
return timeout();case PositionUnavailable():
return positionUnavailable();case LocationNetworkError():
return networkError();case GeocodingFailed():
return geocodingFailed(_that.message);case UnknownLocationFailure():
return unknown(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  permissionDenied,TResult? Function()?  permissionPermanentlyDenied,TResult? Function()?  serviceDisabled,TResult? Function()?  timeout,TResult? Function()?  positionUnavailable,TResult? Function()?  networkError,TResult? Function( String? message)?  geocodingFailed,TResult? Function( String? message)?  unknown,}) {final _that = this;
switch (_that) {
case PermissionDenied() when permissionDenied != null:
return permissionDenied();case PermissionPermanentlyDenied() when permissionPermanentlyDenied != null:
return permissionPermanentlyDenied();case ServiceDisabled() when serviceDisabled != null:
return serviceDisabled();case Timeout() when timeout != null:
return timeout();case PositionUnavailable() when positionUnavailable != null:
return positionUnavailable();case LocationNetworkError() when networkError != null:
return networkError();case GeocodingFailed() when geocodingFailed != null:
return geocodingFailed(_that.message);case UnknownLocationFailure() when unknown != null:
return unknown(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class PermissionDenied implements LocationFailure {
  const PermissionDenied();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionDenied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure.permissionDenied()';
}


}




/// @nodoc


class PermissionPermanentlyDenied implements LocationFailure {
  const PermissionPermanentlyDenied();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PermissionPermanentlyDenied);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure.permissionPermanentlyDenied()';
}


}




/// @nodoc


class ServiceDisabled implements LocationFailure {
  const ServiceDisabled();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServiceDisabled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure.serviceDisabled()';
}


}




/// @nodoc


class Timeout implements LocationFailure {
  const Timeout();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Timeout);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure.timeout()';
}


}




/// @nodoc


class PositionUnavailable implements LocationFailure {
  const PositionUnavailable();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PositionUnavailable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure.positionUnavailable()';
}


}




/// @nodoc


class LocationNetworkError implements LocationFailure {
  const LocationNetworkError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocationNetworkError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LocationFailure.networkError()';
}


}




/// @nodoc


class GeocodingFailed implements LocationFailure {
  const GeocodingFailed({this.message});
  

 final  String? message;

/// Create a copy of LocationFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeocodingFailedCopyWith<GeocodingFailed> get copyWith => _$GeocodingFailedCopyWithImpl<GeocodingFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeocodingFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LocationFailure.geocodingFailed(message: $message)';
}


}

/// @nodoc
abstract mixin class $GeocodingFailedCopyWith<$Res> implements $LocationFailureCopyWith<$Res> {
  factory $GeocodingFailedCopyWith(GeocodingFailed value, $Res Function(GeocodingFailed) _then) = _$GeocodingFailedCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$GeocodingFailedCopyWithImpl<$Res>
    implements $GeocodingFailedCopyWith<$Res> {
  _$GeocodingFailedCopyWithImpl(this._self, this._then);

  final GeocodingFailed _self;
  final $Res Function(GeocodingFailed) _then;

/// Create a copy of LocationFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(GeocodingFailed(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class UnknownLocationFailure implements LocationFailure {
  const UnknownLocationFailure({this.message});
  

 final  String? message;

/// Create a copy of LocationFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnknownLocationFailureCopyWith<UnknownLocationFailure> get copyWith => _$UnknownLocationFailureCopyWithImpl<UnknownLocationFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownLocationFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'LocationFailure.unknown(message: $message)';
}


}

/// @nodoc
abstract mixin class $UnknownLocationFailureCopyWith<$Res> implements $LocationFailureCopyWith<$Res> {
  factory $UnknownLocationFailureCopyWith(UnknownLocationFailure value, $Res Function(UnknownLocationFailure) _then) = _$UnknownLocationFailureCopyWithImpl;
@useResult
$Res call({
 String? message
});




}
/// @nodoc
class _$UnknownLocationFailureCopyWithImpl<$Res>
    implements $UnknownLocationFailureCopyWith<$Res> {
  _$UnknownLocationFailureCopyWithImpl(this._self, this._then);

  final UnknownLocationFailure _self;
  final $Res Function(UnknownLocationFailure) _then;

/// Create a copy of LocationFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = freezed,}) {
  return _then(UnknownLocationFailure(
message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
