// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure()';
}


}

/// @nodoc
class $ProductFailureCopyWith<$Res>  {
$ProductFailureCopyWith(ProductFailure _, $Res Function(ProductFailure) __);
}


/// Adds pattern-matching-related methods to [ProductFailure].
extension ProductFailurePatterns on ProductFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Server value)?  server,TResult Function( _Network value)?  network,TResult Function( _Unauthorized value)?  unauthorized,TResult Function( _InvalidCursor value)?  invalidCursor,TResult Function( _NotFound value)?  notFound,TResult Function( _Cache value)?  cache,TResult Function( _Unknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Server() when server != null:
return server(_that);case _Network() when network != null:
return network(_that);case _Unauthorized() when unauthorized != null:
return unauthorized(_that);case _InvalidCursor() when invalidCursor != null:
return invalidCursor(_that);case _NotFound() when notFound != null:
return notFound(_that);case _Cache() when cache != null:
return cache(_that);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Server value)  server,required TResult Function( _Network value)  network,required TResult Function( _Unauthorized value)  unauthorized,required TResult Function( _InvalidCursor value)  invalidCursor,required TResult Function( _NotFound value)  notFound,required TResult Function( _Cache value)  cache,required TResult Function( _Unknown value)  unknown,}){
final _that = this;
switch (_that) {
case _Server():
return server(_that);case _Network():
return network(_that);case _Unauthorized():
return unauthorized(_that);case _InvalidCursor():
return invalidCursor(_that);case _NotFound():
return notFound(_that);case _Cache():
return cache(_that);case _Unknown():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Server value)?  server,TResult? Function( _Network value)?  network,TResult? Function( _Unauthorized value)?  unauthorized,TResult? Function( _InvalidCursor value)?  invalidCursor,TResult? Function( _NotFound value)?  notFound,TResult? Function( _Cache value)?  cache,TResult? Function( _Unknown value)?  unknown,}){
final _that = this;
switch (_that) {
case _Server() when server != null:
return server(_that);case _Network() when network != null:
return network(_that);case _Unauthorized() when unauthorized != null:
return unauthorized(_that);case _InvalidCursor() when invalidCursor != null:
return invalidCursor(_that);case _NotFound() when notFound != null:
return notFound(_that);case _Cache() when cache != null:
return cache(_that);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  server,TResult Function()?  network,TResult Function()?  unauthorized,TResult Function()?  invalidCursor,TResult Function()?  notFound,TResult Function()?  cache,TResult Function()?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Server() when server != null:
return server();case _Network() when network != null:
return network();case _Unauthorized() when unauthorized != null:
return unauthorized();case _InvalidCursor() when invalidCursor != null:
return invalidCursor();case _NotFound() when notFound != null:
return notFound();case _Cache() when cache != null:
return cache();case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  server,required TResult Function()  network,required TResult Function()  unauthorized,required TResult Function()  invalidCursor,required TResult Function()  notFound,required TResult Function()  cache,required TResult Function()  unknown,}) {final _that = this;
switch (_that) {
case _Server():
return server();case _Network():
return network();case _Unauthorized():
return unauthorized();case _InvalidCursor():
return invalidCursor();case _NotFound():
return notFound();case _Cache():
return cache();case _Unknown():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  server,TResult? Function()?  network,TResult? Function()?  unauthorized,TResult? Function()?  invalidCursor,TResult? Function()?  notFound,TResult? Function()?  cache,TResult? Function()?  unknown,}) {final _that = this;
switch (_that) {
case _Server() when server != null:
return server();case _Network() when network != null:
return network();case _Unauthorized() when unauthorized != null:
return unauthorized();case _InvalidCursor() when invalidCursor != null:
return invalidCursor();case _NotFound() when notFound != null:
return notFound();case _Cache() when cache != null:
return cache();case _Unknown() when unknown != null:
return unknown();case _:
  return null;

}
}

}

/// @nodoc


class _Server implements ProductFailure {
  const _Server();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Server);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.server()';
}


}




/// @nodoc


class _Network implements ProductFailure {
  const _Network();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Network);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.network()';
}


}




/// @nodoc


class _Unauthorized implements ProductFailure {
  const _Unauthorized();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unauthorized);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.unauthorized()';
}


}




/// @nodoc


class _InvalidCursor implements ProductFailure {
  const _InvalidCursor();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InvalidCursor);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.invalidCursor()';
}


}




/// @nodoc


class _NotFound implements ProductFailure {
  const _NotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.notFound()';
}


}




/// @nodoc


class _Cache implements ProductFailure {
  const _Cache();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cache);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.cache()';
}


}




/// @nodoc


class _Unknown implements ProductFailure {
  const _Unknown();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductFailure.unknown()';
}


}




// dart format on
