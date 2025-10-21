// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/auth_entities.dart';
import '../../domain/entities/auth_failure.dart';
import '../../domain/entities/auth_value_object.dart';
import '../../domain/repositories/i_auth_repository.dart';
import '../datasource/auth_local_data_source.dart';
import '../datasource/auth_remote_data_source.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  const AuthRepositoryImpl(this._remote, this._local);

  // ───────────────── OTP ─────────────────
  @override
  Future<Either<AuthFailure, Unit>> startOtp({
    required OtpContact contact,
  }) async {
    try {
      await _remote.startOtp(contact: contact);
      return right(unit);
    } catch (e) {
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.serverError()),
      );
    }
  }

  @override
  Future<Either<AuthFailure, AuthSession>> verifyOtp({
    required OtpContact contact,
    required OtpCode code,
    // required DeviceInfo device,
  }) async {
    try {
      final session = await _remote.verifyOtp(
        contact: contact,
        code: code,
        // device: device,
      );
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      // Prefer a specific failure for OTP paths
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.otpInvalid()),
      );
    }
  }

  // ─────────────── Social sign-in ───────────────
  @override
  Future<Either<AuthFailure, AuthSession>> signInWithGoogle({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  }) async {
    try {
      final session = await _remote.signInWithGoogle(
        idToken: idToken,
        // device: device,
      );
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.serverError()),
      );
    }
  }

  @override
  Future<Either<AuthFailure, AuthSession>> signInWithApple({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  }) async {
    try {
      final session = await _remote.signInWithApple(
        idToken: idToken,
        // device: device,
      );
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.serverError()),
      );
    }
  }

  // ───────────────── Guest ────────────────
  @override
  Future<Either<AuthFailure, AuthSession>> continueAsGuest({
    required DeviceInfo device,
  }) async {
    try {
      final session = await _remote.continueAsGuest(device: device);
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.serverError()),
      );
    }
  }

  // ─────────────── Token refresh ───────────────
  @override
  Future<Either<AuthFailure, AuthSession>> refreshToken({
    required JwtToken refreshToken,
  }) async {
    try {
      final session = await _remote.refreshToken(
        refreshToken: refreshToken.getOrCrash(),
      );
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.unauthorized()),
      );
    }
  }

  // ─────────────── Email/Password ───────────────
  @override
  Future<Either<AuthFailure, AuthSession>> loginWithEmailPassword({
    required EmailAddress email,
    required Password password,
  }) async {
    try {
      final session = await _remote.loginWithEmailPassword(
        email: email,
        password: password,
      );
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      return left(
        _mapToAuthFailure(
          e,
          fallback: AuthFailure.invalidEmailAndPasswordCombination(),
        ),
      );
    }
  }

  @override
  Future<Either<AuthFailure, AuthSession>> registerWithEmailPassword({
    required EmailAddress email,
    required Password password,
    required FirstName firstName,
    LastName? lastName,
  }) async {
    try {
      final session = await _remote.registerWithEmailPassword(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
      );
      await _local.saveSession(session as AuthSession);
      return right(session as AuthSession);
    } catch (e) {
      return left(
        _mapToAuthFailure(e, fallback: const AuthFailure.serverError()),
      );
    }
  }

  // ─────────────── Cache / session ─────────────
  @override
  Future<Option<AuthSession>> getCachedSession() async {
    final s = await _local.readSession();
    return optionOf(s);
  }

  @override
  Future<Unit> cacheSession(AuthSession session) async {
    await _local.saveSession(session);
    return unit;
  }

  @override
  Future<Unit> clearCachedSession() async {
    await _local.clearSession();
    return unit;
  }

  @override
  Future<Either<AuthFailure, Unit>> signOut() async {
    try {
      // (Optionally call remote to revoke)
      await _local.clearSession();
      return right(unit);
    } catch (e) {
      return left(_mapToAuthFailure(e, fallback: const AuthFailure.cache()));
    }
  }

  // ─────────────── Error mapping ───────────────
  AuthFailure _mapToAuthFailure(Object error, {required AuthFailure fallback}) {
    if (error is TimeoutException) return const AuthFailure.networkError();
    // Map your real exceptions here:
    // if (error is UnauthorizedException) return const AuthFailure.unauthorized();
    // if (error is NetworkException)      return const AuthFailure.networkError();
    // if (error is OtpInvalidException)   return const AuthFailure.otpInvalid();
    // if (error is TokenExpiredException) return const AuthFailure.tokenExpired();
    // if (error is CancelledByUser)       return const AuthFailure.cancelledByUser();
    // if (error is CacheException)        return const AuthFailure.cache();
    return fallback;
  }

  @override
  Future<Either<AuthFailure, Unit>> personalizedBootstrap({
    GeoSnapshot? lastGeo,
  }) {
    // TODO: implement personalizedBootstrap
    throw UnimplementedError();
  }

  @override
  Future<Either<AuthFailure, Unit>> resendOtp({required OtpContact contact}) {
    // TODO: implement resendOtp
    throw UnimplementedError();
  }

  @override
  Future<Either<AuthFailure, UserProfile>> setupProfile({
    required FirstName firstName,
    LastName? lastName,
    Gender? gender,
    Birthday? birthday,
    ReferralCode? referral,
    UrlString? avatarUrl,
  }) {
    // TODO: implement setupProfile
    throw UnimplementedError();
  }
}
