// import 'package:freezed_annotation/freezed_annotation.dart';
// import 'package:dartz/dartz.dart';
//
// import '../../../domain/entities/auth_entities.dart';
//
// part 'auth_state.freezed.dart';
//
// enum AuthStatus {
//   idle,
//   loading,
//   codeSent,       // after startOtp/resendOtp
//   verifying,      // during verifyOtp
//   guestReady,     // guest session obtained
//   userReady,      // user session obtained
//   refreshing,     // during refreshToken
//   signedOut,      // after signOut
//   profileUpdating,
//   personalized,
//   failure,
// }
//
// @freezed
// class AuthState with _$AuthState {
//   const factory AuthState({
//     required AuthStatus status,
//     AuthSession? session,
//     UserProfile? profile,
//     String? message,
//     Option<Duration>? resendCooldown, // e.g., Some(Duration(seconds: 30)) or none
//   }) = _AuthState;
//
//   factory AuthState.initial() => AuthState(
//     status: AuthStatus.idle,
//     session: null,
//     profile: null,
//     message: null,
//     resendCooldown: none(),
//   );
//
//   @override
//   // TODO: implement message
//   String? get message => throw UnimplementedError();
//
//   @override
//   // TODO: implement profile
//   UserProfile? get profile => throw UnimplementedError();
//
//   @override
//   // TODO: implement resendCooldown
//   Option<Duration>? get resendCooldown => throw UnimplementedError();
//
//   @override
//   // TODO: implement session
//   AuthSession? get session => throw UnimplementedError();
//
//   @override
//   // TODO: implement status
//   AuthStatus get status => throw UnimplementedError();
//
//
// }
