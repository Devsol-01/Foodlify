import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_failure.freezed.dart';

@freezed
class AuthFailure with _$AuthFailure {
  // Generic
  const factory AuthFailure.serverError() = ServerError;
  const factory AuthFailure.networkError() = NetworkError;
  const factory AuthFailure.unauthorized() = Unauthorized;
  const factory AuthFailure.tokenExpired() = TokenExpired;
  const factory AuthFailure.cancelledByUser() = CancelledByUser;
  const factory AuthFailure.cache() = CacheFailure;
  // OTP / email
  const factory AuthFailure.emailAlreadyInUse() = EmailAlreadyInUse;
  const factory AuthFailure.invalidEmailAndPasswordCombination() =
      InvalidEmailAndPasswordCombination; // if you ever add password
  const factory AuthFailure.otpInvalid() = OtpInvalid;
  // Social
  const factory AuthFailure.googleSignInAborted() = GoogleSignInAborted;
  const factory AuthFailure.appleSignInAborted() = AppleSignInAborted;
  const factory AuthFailure.invalidIdToken() = InvalidIdToken;
  // First-time setup / PIN (optional)
  const factory AuthFailure.pinSetupFailed() = PinSetupFailed;
  const factory AuthFailure.accountNotFound() = AccountNotFound;
  // Escape hatch
  const factory AuthFailure.custom({required String message}) =
      CustomAuthFailure;
}

// Optional: map to user-friendly message
extension AuthFailureX on AuthFailure {
  String message() => when(
    serverError: () => 'Server error. Please try again.',
    networkError: () => 'No internet connection.',
    unauthorized: () => 'You’re not authorized. Please sign in again.',
    tokenExpired: () => 'Session expired. Please sign in.',
    cancelledByUser: () => 'Sign-in cancelled.',
    emailAlreadyInUse: () => 'Email already in use.',
    invalidEmailAndPasswordCombination: () => 'Invalid credentials.',
    otpInvalid: () => 'Invalid or expired OTP code.',
    googleSignInAborted: () => 'Google sign-in cancelled.',
    appleSignInAborted: () => 'Apple sign-in cancelled.',
    invalidIdToken: () => 'Invalid identity token.',
    pinSetupFailed: () => 'Couldn’t set up your PIN.',
    accountNotFound: () => 'We couldn’t find that account.',
    custom: (m) => m,
    cache: () => 'Already Cache',
  );
}
