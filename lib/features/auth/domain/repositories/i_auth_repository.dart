// lib/features/auth/domain/repositories/auth_repository.dart
import 'package:dartz/dartz.dart';

import '../../../../core/entities/failure.dart';
import '../entities/auth_entities.dart';
import '../entities/auth_failure.dart';
import '../entities/auth_value_object.dart';

abstract class AuthRepository {
  // ── OTP flow ──────────────────────────────────────────────
  Future<Either<AuthFailure, Unit>> startOtp({required OtpContact contact});
  Future<Either<AuthFailure, Unit>> resendOtp({required OtpContact contact});
  Future<Either<AuthFailure, AuthSession>> verifyOtp({
    required OtpContact contact,
    required OtpCode code,
    // required DeviceInfo device,
  });

// ── Login flow ─────────────────────────────────────────────
  Future<Either<AuthFailure, AuthSession>> loginWithEmailPassword({
    required EmailAddress email,
    required Password password,
  });

  // ── Register flow ────────────────────────────────────────
  Future<Either<AuthFailure, AuthSession>> registerWithEmailPassword({
    required EmailAddress email,
    required Password password,
    required FirstName firstName,
    LastName? lastName,
  });

  // ── Social login ─────────────────────────────────────────
  Future<Either<AuthFailure, AuthSession>> signInWithGoogle({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  });

  Future<Either<AuthFailure, AuthSession>> signInWithApple({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  });

  // ── Guest login ──────────────────────────────────────────
  Future<Either<AuthFailure, AuthSession>> continueAsGuest({
    required DeviceInfo device,
  });

  // ── Session lifecycle ────────────────────────────────────
  Future<Either<AuthFailure, AuthSession>> refreshToken({
    required JwtToken refreshToken,
  });

  Future<Either<AuthFailure, Unit>> signOut();

  // ── Profile setup ────────────────────────────────────────
  Future<Either<AuthFailure, UserProfile>> setupProfile({
    required FirstName firstName,
    LastName? lastName,
    Gender? gender,
    Birthday? birthday,
    ReferralCode? referral,
    UrlString? avatarUrl,
  });

  // ── Personalization / bootstrap ──────────────────────────
  Future<Either<AuthFailure, Unit>> personalizedBootstrap({
    GeoSnapshot? lastGeo,
  });

  // ── Cache (local persistence) ────────────────────────────
  Future<Option<AuthSession>> getCachedSession();
  Future<Unit> cacheSession(AuthSession session);
  Future<Unit> clearCachedSession();
}
