// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthFailure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure()';
}


}

/// @nodoc
class $AuthFailureCopyWith<$Res>  {
$AuthFailureCopyWith(AuthFailure _, $Res Function(AuthFailure) __);
}


/// Adds pattern-matching-related methods to [AuthFailure].
extension AuthFailurePatterns on AuthFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ServerError value)?  serverError,TResult Function( NetworkError value)?  networkError,TResult Function( Unauthorized value)?  unauthorized,TResult Function( TokenExpired value)?  tokenExpired,TResult Function( CancelledByUser value)?  cancelledByUser,TResult Function( CacheFailure value)?  cache,TResult Function( EmailAlreadyInUse value)?  emailAlreadyInUse,TResult Function( InvalidEmailAndPasswordCombination value)?  invalidEmailAndPasswordCombination,TResult Function( OtpInvalid value)?  otpInvalid,TResult Function( GoogleSignInAborted value)?  googleSignInAborted,TResult Function( AppleSignInAborted value)?  appleSignInAborted,TResult Function( InvalidIdToken value)?  invalidIdToken,TResult Function( PinSetupFailed value)?  pinSetupFailed,TResult Function( AccountNotFound value)?  accountNotFound,TResult Function( CustomAuthFailure value)?  custom,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ServerError() when serverError != null:
return serverError(_that);case NetworkError() when networkError != null:
return networkError(_that);case Unauthorized() when unauthorized != null:
return unauthorized(_that);case TokenExpired() when tokenExpired != null:
return tokenExpired(_that);case CancelledByUser() when cancelledByUser != null:
return cancelledByUser(_that);case CacheFailure() when cache != null:
return cache(_that);case EmailAlreadyInUse() when emailAlreadyInUse != null:
return emailAlreadyInUse(_that);case InvalidEmailAndPasswordCombination() when invalidEmailAndPasswordCombination != null:
return invalidEmailAndPasswordCombination(_that);case OtpInvalid() when otpInvalid != null:
return otpInvalid(_that);case GoogleSignInAborted() when googleSignInAborted != null:
return googleSignInAborted(_that);case AppleSignInAborted() when appleSignInAborted != null:
return appleSignInAborted(_that);case InvalidIdToken() when invalidIdToken != null:
return invalidIdToken(_that);case PinSetupFailed() when pinSetupFailed != null:
return pinSetupFailed(_that);case AccountNotFound() when accountNotFound != null:
return accountNotFound(_that);case CustomAuthFailure() when custom != null:
return custom(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ServerError value)  serverError,required TResult Function( NetworkError value)  networkError,required TResult Function( Unauthorized value)  unauthorized,required TResult Function( TokenExpired value)  tokenExpired,required TResult Function( CancelledByUser value)  cancelledByUser,required TResult Function( CacheFailure value)  cache,required TResult Function( EmailAlreadyInUse value)  emailAlreadyInUse,required TResult Function( InvalidEmailAndPasswordCombination value)  invalidEmailAndPasswordCombination,required TResult Function( OtpInvalid value)  otpInvalid,required TResult Function( GoogleSignInAborted value)  googleSignInAborted,required TResult Function( AppleSignInAborted value)  appleSignInAborted,required TResult Function( InvalidIdToken value)  invalidIdToken,required TResult Function( PinSetupFailed value)  pinSetupFailed,required TResult Function( AccountNotFound value)  accountNotFound,required TResult Function( CustomAuthFailure value)  custom,}){
final _that = this;
switch (_that) {
case ServerError():
return serverError(_that);case NetworkError():
return networkError(_that);case Unauthorized():
return unauthorized(_that);case TokenExpired():
return tokenExpired(_that);case CancelledByUser():
return cancelledByUser(_that);case CacheFailure():
return cache(_that);case EmailAlreadyInUse():
return emailAlreadyInUse(_that);case InvalidEmailAndPasswordCombination():
return invalidEmailAndPasswordCombination(_that);case OtpInvalid():
return otpInvalid(_that);case GoogleSignInAborted():
return googleSignInAborted(_that);case AppleSignInAborted():
return appleSignInAborted(_that);case InvalidIdToken():
return invalidIdToken(_that);case PinSetupFailed():
return pinSetupFailed(_that);case AccountNotFound():
return accountNotFound(_that);case CustomAuthFailure():
return custom(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ServerError value)?  serverError,TResult? Function( NetworkError value)?  networkError,TResult? Function( Unauthorized value)?  unauthorized,TResult? Function( TokenExpired value)?  tokenExpired,TResult? Function( CancelledByUser value)?  cancelledByUser,TResult? Function( CacheFailure value)?  cache,TResult? Function( EmailAlreadyInUse value)?  emailAlreadyInUse,TResult? Function( InvalidEmailAndPasswordCombination value)?  invalidEmailAndPasswordCombination,TResult? Function( OtpInvalid value)?  otpInvalid,TResult? Function( GoogleSignInAborted value)?  googleSignInAborted,TResult? Function( AppleSignInAborted value)?  appleSignInAborted,TResult? Function( InvalidIdToken value)?  invalidIdToken,TResult? Function( PinSetupFailed value)?  pinSetupFailed,TResult? Function( AccountNotFound value)?  accountNotFound,TResult? Function( CustomAuthFailure value)?  custom,}){
final _that = this;
switch (_that) {
case ServerError() when serverError != null:
return serverError(_that);case NetworkError() when networkError != null:
return networkError(_that);case Unauthorized() when unauthorized != null:
return unauthorized(_that);case TokenExpired() when tokenExpired != null:
return tokenExpired(_that);case CancelledByUser() when cancelledByUser != null:
return cancelledByUser(_that);case CacheFailure() when cache != null:
return cache(_that);case EmailAlreadyInUse() when emailAlreadyInUse != null:
return emailAlreadyInUse(_that);case InvalidEmailAndPasswordCombination() when invalidEmailAndPasswordCombination != null:
return invalidEmailAndPasswordCombination(_that);case OtpInvalid() when otpInvalid != null:
return otpInvalid(_that);case GoogleSignInAborted() when googleSignInAborted != null:
return googleSignInAborted(_that);case AppleSignInAborted() when appleSignInAborted != null:
return appleSignInAborted(_that);case InvalidIdToken() when invalidIdToken != null:
return invalidIdToken(_that);case PinSetupFailed() when pinSetupFailed != null:
return pinSetupFailed(_that);case AccountNotFound() when accountNotFound != null:
return accountNotFound(_that);case CustomAuthFailure() when custom != null:
return custom(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  serverError,TResult Function()?  networkError,TResult Function()?  unauthorized,TResult Function()?  tokenExpired,TResult Function()?  cancelledByUser,TResult Function()?  cache,TResult Function()?  emailAlreadyInUse,TResult Function()?  invalidEmailAndPasswordCombination,TResult Function()?  otpInvalid,TResult Function()?  googleSignInAborted,TResult Function()?  appleSignInAborted,TResult Function()?  invalidIdToken,TResult Function()?  pinSetupFailed,TResult Function()?  accountNotFound,TResult Function( String message)?  custom,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ServerError() when serverError != null:
return serverError();case NetworkError() when networkError != null:
return networkError();case Unauthorized() when unauthorized != null:
return unauthorized();case TokenExpired() when tokenExpired != null:
return tokenExpired();case CancelledByUser() when cancelledByUser != null:
return cancelledByUser();case CacheFailure() when cache != null:
return cache();case EmailAlreadyInUse() when emailAlreadyInUse != null:
return emailAlreadyInUse();case InvalidEmailAndPasswordCombination() when invalidEmailAndPasswordCombination != null:
return invalidEmailAndPasswordCombination();case OtpInvalid() when otpInvalid != null:
return otpInvalid();case GoogleSignInAborted() when googleSignInAborted != null:
return googleSignInAborted();case AppleSignInAborted() when appleSignInAborted != null:
return appleSignInAborted();case InvalidIdToken() when invalidIdToken != null:
return invalidIdToken();case PinSetupFailed() when pinSetupFailed != null:
return pinSetupFailed();case AccountNotFound() when accountNotFound != null:
return accountNotFound();case CustomAuthFailure() when custom != null:
return custom(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  serverError,required TResult Function()  networkError,required TResult Function()  unauthorized,required TResult Function()  tokenExpired,required TResult Function()  cancelledByUser,required TResult Function()  cache,required TResult Function()  emailAlreadyInUse,required TResult Function()  invalidEmailAndPasswordCombination,required TResult Function()  otpInvalid,required TResult Function()  googleSignInAborted,required TResult Function()  appleSignInAborted,required TResult Function()  invalidIdToken,required TResult Function()  pinSetupFailed,required TResult Function()  accountNotFound,required TResult Function( String message)  custom,}) {final _that = this;
switch (_that) {
case ServerError():
return serverError();case NetworkError():
return networkError();case Unauthorized():
return unauthorized();case TokenExpired():
return tokenExpired();case CancelledByUser():
return cancelledByUser();case CacheFailure():
return cache();case EmailAlreadyInUse():
return emailAlreadyInUse();case InvalidEmailAndPasswordCombination():
return invalidEmailAndPasswordCombination();case OtpInvalid():
return otpInvalid();case GoogleSignInAborted():
return googleSignInAborted();case AppleSignInAborted():
return appleSignInAborted();case InvalidIdToken():
return invalidIdToken();case PinSetupFailed():
return pinSetupFailed();case AccountNotFound():
return accountNotFound();case CustomAuthFailure():
return custom(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  serverError,TResult? Function()?  networkError,TResult? Function()?  unauthorized,TResult? Function()?  tokenExpired,TResult? Function()?  cancelledByUser,TResult? Function()?  cache,TResult? Function()?  emailAlreadyInUse,TResult? Function()?  invalidEmailAndPasswordCombination,TResult? Function()?  otpInvalid,TResult? Function()?  googleSignInAborted,TResult? Function()?  appleSignInAborted,TResult? Function()?  invalidIdToken,TResult? Function()?  pinSetupFailed,TResult? Function()?  accountNotFound,TResult? Function( String message)?  custom,}) {final _that = this;
switch (_that) {
case ServerError() when serverError != null:
return serverError();case NetworkError() when networkError != null:
return networkError();case Unauthorized() when unauthorized != null:
return unauthorized();case TokenExpired() when tokenExpired != null:
return tokenExpired();case CancelledByUser() when cancelledByUser != null:
return cancelledByUser();case CacheFailure() when cache != null:
return cache();case EmailAlreadyInUse() when emailAlreadyInUse != null:
return emailAlreadyInUse();case InvalidEmailAndPasswordCombination() when invalidEmailAndPasswordCombination != null:
return invalidEmailAndPasswordCombination();case OtpInvalid() when otpInvalid != null:
return otpInvalid();case GoogleSignInAborted() when googleSignInAborted != null:
return googleSignInAborted();case AppleSignInAborted() when appleSignInAborted != null:
return appleSignInAborted();case InvalidIdToken() when invalidIdToken != null:
return invalidIdToken();case PinSetupFailed() when pinSetupFailed != null:
return pinSetupFailed();case AccountNotFound() when accountNotFound != null:
return accountNotFound();case CustomAuthFailure() when custom != null:
return custom(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class ServerError implements AuthFailure {
  const ServerError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.serverError()';
}


}




/// @nodoc


class NetworkError implements AuthFailure {
  const NetworkError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NetworkError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.networkError()';
}


}




/// @nodoc


class Unauthorized implements AuthFailure {
  const Unauthorized();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Unauthorized);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.unauthorized()';
}


}




/// @nodoc


class TokenExpired implements AuthFailure {
  const TokenExpired();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenExpired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.tokenExpired()';
}


}




/// @nodoc


class CancelledByUser implements AuthFailure {
  const CancelledByUser();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CancelledByUser);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.cancelledByUser()';
}


}




/// @nodoc


class CacheFailure implements AuthFailure {
  const CacheFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CacheFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.cache()';
}


}




/// @nodoc


class EmailAlreadyInUse implements AuthFailure {
  const EmailAlreadyInUse();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailAlreadyInUse);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.emailAlreadyInUse()';
}


}




/// @nodoc


class InvalidEmailAndPasswordCombination implements AuthFailure {
  const InvalidEmailAndPasswordCombination();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidEmailAndPasswordCombination);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.invalidEmailAndPasswordCombination()';
}


}




/// @nodoc


class OtpInvalid implements AuthFailure {
  const OtpInvalid();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtpInvalid);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.otpInvalid()';
}


}




/// @nodoc


class GoogleSignInAborted implements AuthFailure {
  const GoogleSignInAborted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleSignInAborted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.googleSignInAborted()';
}


}




/// @nodoc


class AppleSignInAborted implements AuthFailure {
  const AppleSignInAborted();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppleSignInAborted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.appleSignInAborted()';
}


}




/// @nodoc


class InvalidIdToken implements AuthFailure {
  const InvalidIdToken();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InvalidIdToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.invalidIdToken()';
}


}




/// @nodoc


class PinSetupFailed implements AuthFailure {
  const PinSetupFailed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PinSetupFailed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.pinSetupFailed()';
}


}




/// @nodoc


class AccountNotFound implements AuthFailure {
  const AccountNotFound();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountNotFound);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AuthFailure.accountNotFound()';
}


}




/// @nodoc


class CustomAuthFailure implements AuthFailure {
  const CustomAuthFailure({required this.message});
  

 final  String message;

/// Create a copy of AuthFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomAuthFailureCopyWith<CustomAuthFailure> get copyWith => _$CustomAuthFailureCopyWithImpl<CustomAuthFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomAuthFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'AuthFailure.custom(message: $message)';
}


}

/// @nodoc
abstract mixin class $CustomAuthFailureCopyWith<$Res> implements $AuthFailureCopyWith<$Res> {
  factory $CustomAuthFailureCopyWith(CustomAuthFailure value, $Res Function(CustomAuthFailure) _then) = _$CustomAuthFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$CustomAuthFailureCopyWithImpl<$Res>
    implements $CustomAuthFailureCopyWith<$Res> {
  _$CustomAuthFailureCopyWithImpl(this._self, this._then);

  final CustomAuthFailure _self;
  final $Res Function(CustomAuthFailure) _then;

/// Create a copy of AuthFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(CustomAuthFailure(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
