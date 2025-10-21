// lib/features/auth/data/datasource/auth_remote_data_source.dart
import 'package:injectable/injectable.dart';

import '../../../../core/network/api_client.dart'; // adjust to your ApiClient path
import '../../domain/entities/auth_entities.dart';
import '../../domain/entities/auth_value_object.dart';

import 'dart:async';

/// Remote source contract (throws on error; repo maps to Either<AuthFailure, T>)
abstract class AuthRemoteDataSource {
  // OTP
  Future<void> startOtp({required OtpContact contact});
  Future<void> resendOtp({required OtpContact contact});
  Future<AuthSession> verifyOtp({
    required OtpContact contact,
    required OtpCode code,
    // required DeviceInfo device,
  });

  // Social
  Future<AuthSession> signInWithGoogle({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  });
  Future<AuthSession> signInWithApple({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  });

  // Guest
  Future<AuthSession> continueAsGuest({required DeviceInfo device});

  // Token refresh
  Future<AuthSession> refreshToken({required String refreshToken});

  // Profile setup
  Future<UserProfile> setupProfile({
    required FirstName firstName,
    LastName? lastName,
    Gender? gender,
    Birthday? birthday,
    ReferralCode? referral,
    UrlString? avatarUrl,
  });

  // Personalized warmup (e.g., prefetch feed, caches…)
  Future<void> personalizedBootstrap({GeoSnapshot? lastGeo});

  Future<AuthSession> loginWithEmailPassword({
    required EmailAddress email,
    required Password password,
  });

  Future<AuthSession> registerWithEmailPassword({
    required EmailAddress email,
    required Password password,
    required FirstName firstName,
    LastName? lastName,
  });
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _api;
  const AuthRemoteDataSourceImpl(this._api);

  // ───────────────── OTP ─────────────────

  @override
  Future<void> startOtp({required OtpContact contact}) async {
    final payload = _contactJson(contact);
    await _api.post('/auth/otp/start', body: payload);
  }

  @override
  Future<void> resendOtp({required OtpContact contact}) async {
    final payload = _contactJson(contact);
    await _api.post('/auth/otp/resend', body: payload);
  }

  @override
  Future<AuthSession> verifyOtp({
    required OtpContact contact,
    required OtpCode code,
    // required DeviceInfo device,
  }) async {
    final res = await _api.post(
      '/auth/otp/verify',
      body: {
        ..._contactJson(contact),
        'code': code.getOrCrash(),
        // 'device': _deviceJson(device),
      },
    );
    return _mapAuthSession(res);
  }

  // ───────────────── Social ─────────────────

  @override
  Future<AuthSession> signInWithGoogle({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  }) async {
    final res = await _api.post(
      '/auth/google',
      body: {
        'idToken': idToken.getOrCrash(),
        // 'device': _deviceJson(device),
      },
    );
    return _mapAuthSession(res);
  }

  @override
  Future<AuthSession> signInWithApple({
    required SocialIdToken idToken,
    // required DeviceInfo device,
  }) async {
    final res = await _api.post(
      '/auth/apple',
      body: {
        'idToken': idToken.getOrCrash(),
        // 'device': _deviceJson(device),
      },
    );
    return _mapAuthSession(res);
  }

  // ───────────────── Guest ─────────────────

  @override
  Future<AuthSession> continueAsGuest({required DeviceInfo device}) async {
    final res = await _api.post(
      '/auth/guest',
      body: {'device': _deviceJson(device)},
    );
    return _mapAuthSession(res);
  }

  // ───────────────── Token refresh ─────────────────

  @override
  Future<AuthSession> refreshToken({required String refreshToken}) async {
    final res = await _api.post(
      '/auth/refresh',
      body: {'refreshToken': refreshToken},
    );
    return _mapAuthSession(res);
  }

  // ───────────────── Profile setup ─────────────────

  @override
  Future<UserProfile> setupProfile({
    required FirstName firstName,
    LastName? lastName,
    Gender? gender,
    Birthday? birthday,
    ReferralCode? referral,
    UrlString? avatarUrl,
  }) async {
    final res = await _api.post(
      '/auth/profile/setup',
      body: {
        'firstName': firstName.getOrCrash(),
        if (lastName != null && lastName.isValid())
          'lastName': lastName.getOrCrash(),
        if (gender != null && gender.isValid())
          'gender': gender.getOrCrash(), // e.g. male/female/other
        if (birthday != null && birthday.isValid())
          'birthday': birthday.getOrCrash(), // e.g. MM/DD
        if (referral != null && referral.isValid())
          'referral': referral.getOrCrash(),
        if (avatarUrl != null && avatarUrl.isValid())
          'avatarUrl': avatarUrl.getOrCrash(),
      },
    );
    return _mapUserProfile(res);
  }

  // ─────────────── Email/Password ───────────────

  @override
  Future<AuthSession> loginWithEmailPassword({
    required EmailAddress email,
    required Password password,
  }) async {
    final res = await _api.post(
      '/auth/login',
      body: {'email': email.getOrCrash(), 'password': email.getOrCrash()},
    );
    return _mapAuthSession(res);
  }

  @override
  Future<AuthSession> registerWithEmailPassword({
    required EmailAddress email,
    required Password password,
    required FirstName firstName,
    LastName? lastName,
  }) async {
    final res = await _api.post(
      '/auth/register',
      body: {
        'email': email.getOrCrash(),
        'password': password.getOrCrash(),
        'firstName': firstName.getOrCrash(),
        if (lastName != null && lastName.isValid()) 'lastName': lastName.getOrCrash(),
      },
    );
    return _mapAuthSession(res);
  }

  // ───────────────── Personalized bootstrap ─────────────────

  @override
  Future<void> personalizedBootstrap({GeoSnapshot? lastGeo}) async {
    await _api.post(
      '/bootstrap/personalized',
      body: {
        if (lastGeo != null)
          'geo': {
            'lat': lastGeo.point.latOrCrash,
            'lng': lastGeo.point.lngOrCrash,
            if (lastGeo.accuracyMeters != null)
              'accuracy': lastGeo.accuracyMeters!,
            'timestamp': lastGeo.timestamp.toIso8601String(),
          },
      },
    );
  }

  // ───────────────── Helpers ─────────────────

  /// Build JSON for device snapshot
  Map<String, dynamic> _deviceJson(DeviceInfo device) => {
    'id': device.deviceId.getOrCrash(),
    'platform': device.platform.name,
    'pushToken': device.pushToken?.getOrElse(''),
    'appVersion': device.appVersion.getOrCrash(),
  };

  /// Build JSON for OTP contact.
  ///
  /// If your `OtpContact` is a **plain class** with `value` and `method`:
  ///   contact.value / contact.method
  ///
  /// If it’s a **Freezed union**:
  ///   contact.when(phone: (p) => ..., email: (e) => ...)
  Map<String, dynamic> _contactJson(OtpContact contact) {
    // —— STYLE A: plain class (current default) ——————————
    // Adjust these property names to your actual VO API.
    return {
      'contact': contact.value, // e.g. "+2348012345678" or "user@email.com"
      'method': contact, // "phone" | "email"
    };

    // —— STYLE B: Freezed union ———————————————
    // return {
    //   'contact': contact.when(phone: (p) => p.getOrCrash(), email: (e) => e.getOrCrash()),
    //   'method': contact.when(phone: (_) => 'phone', email: (_) => 'email'),
    // };
  }

  /// Centralized mapping hooks (leave unimplemented until DTOs are ready)
  AuthSession _mapAuthSession(Map<String, dynamic> json) {
    // TODO: Parse API JSON → VOs + Entities (AuthSession)
    throw UnimplementedError('AuthSession mapping not implemented yet.');
  }

  UserProfile _mapUserProfile(Map<String, dynamic> json) {
    // TODO: Parse API JSON → VOs + Entities (UserProfile)
    throw UnimplementedError('UserProfile mapping not implemented yet.');
  }
}
