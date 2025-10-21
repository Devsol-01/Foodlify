// import 'package:freezed_annotation/freezed_annotation.dart';
//
// import '../../../../../core/local_data/device_info/device_info.dart';
// import '../../../domain/entities/auth_entities.dart' hide DeviceInfo;
// import '../../../domain/entities/auth_value_object.dart';
//
// part 'auth_event.freezed.dart';
//
// @freezed
// class AuthEvent with _$AuthEvent {
//   const factory AuthEvent.init() = AuthInit;
//
//   // OTP
//   const factory AuthEvent.startOtp({required OtpContact contact}) = AuthStartOtp;
//   const factory AuthEvent.resendOtp({required OtpContact contact}) = AuthResendOtp;
//   const factory AuthEvent.verifyOtp({
//     required OtpContact contact,
//     required OtpCode code,
//     required DeviceInfo device,
//   }) = AuthVerifyOtp;
//
//   // Guest
//   const factory AuthEvent.continueAsGuest({required DeviceInfo device}) = AuthContinueAsGuest;
//
//   // Social
//   const factory AuthEvent.signInWithGoogle({required SocialIdToken idToken, required DeviceInfo device}) = AuthSignInWithGoogle;
//   const factory AuthEvent.signInWithApple({required SocialIdToken idToken, required DeviceInfo device}) = AuthSignInWithApple;
//
//   // Session lifecycle
//   const factory AuthEvent.refreshToken({required JwtToken refreshToken}) = AuthRefreshToken;
//   const factory AuthEvent.signOut() = AuthSignOut;
//
//   // Profile
//   const factory AuthEvent.setupProfile({
//     required FirstName firstName,
//     LastName? lastName,
//     Gender? gender,
//     Birthday? birthday,
//     ReferralCode? referral,
//     UrlString? avatarUrl,
//   }) = AuthSetupProfile;
//
//   // Personalization/bootstrap
//   const factory AuthEvent.personalizedBootstrap({GeoSnapshot? lastGeo}) = AuthPersonalizedBootstrap;
// }
