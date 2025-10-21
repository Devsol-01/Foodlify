// lib/features/auth/data/datasource/auth_remote_data_source.dart
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/auth_entities.dart';
import '../../domain/entities/auth_value_object.dart';
import 'auth_local_data_source.dart';
import 'auth_remote_data_source.dart';

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;
  final AuthLocalDataSource local;
  const AuthRemoteDataSourceImpl(this.dio,this.local);

  // ───────────────── OTP ─────────────────

  @override
  Future<void> startOtp({required OtpContact contact}) async {
    // The backend expects a single "username" field (email or +countrycode phone)
    final username = contact.getOrCrash(); // OtpContact extends ValueObject<String>

    final response = await dio.post<Map<String, dynamic>>(
      '/user/auth/start', // baseUrl should be http://localhost:8080/api/v2/
      data: {'username': username},
      options: Options(
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // Expected:
    // 200 success → { status: "success", data: { access_token, account_state, next_step, otp_ref } }
    // 422 fail    → { status: "fail", message: "Invalid email or phone format" }

    final code = response.statusCode ?? 0;
    final data = response.data;

    if (code == 200 && data != null && data['status'] == 'success') {
      // If you want to cache anything for the next step (optional, NOT required here):
      // final Map<String, dynamic> payload = data['data'] ?? {};
      // final otpRef = payload['otp_ref'] as String?;
      // final next = payload['next_step'] as String?;
      // final tempAccess = payload['access_token'] as String?;
      //
      // Store in repo/usecase layer (recommended) via SecureStorage/SharedPreferences.
      // Return void as per the interface.
      return;
    }

    if (code == 422) {
      final msg = (data is Map && data!['message'] is String)
          ? data['message'] as String
          : 'Invalid email or phone format';
      throw Exception(msg);
    }

    // Any other unexpected status
    throw Exception(response.statusMessage ?? 'Unexpected status: $code');
  }

  @override
  Future<void> resendOtp({required OtpContact contact}) async {
    throw UnimplementedError();
  }

  @override
  Future<AuthSession> verifyOtp({
    required OtpContact contact,
    required OtpCode code,
  }) async {
    throw UnimplementedError();
  }

  // ───────────────── Social ─────────────────

  @override
  Future<AuthSession> signInWithGoogle({
    required SocialIdToken idToken,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future<AuthSession> signInWithApple({
    required SocialIdToken idToken,
  }) async {
    throw UnimplementedError();
  }

  // ───────────────── Guest ─────────────────

  @override
  Future<AuthSession> continueAsGuest({required DeviceInfo device}) async {
    throw UnimplementedError();
  }

  // ───────────────── Token refresh ─────────────────

  @override
  Future<AuthSession> refreshToken({required String refreshToken}) async {
    throw UnimplementedError();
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
    // Read access token from saved storage
    final token = await local.readAccessToken();
    if (token == null || token.isEmpty) {
      throw Exception('Missing or invalid token');
    }

    int? birthMonth;
    int? birthDay;
    if (birthday != null && birthday.isValid()) {
      final mmdd = birthday.getOrCrash();
      final parts = mmdd.split('/');
      if (parts.length == 2) {
        birthMonth = int.tryParse(parts[0]);
        birthDay = int.tryParse(parts[1]);
      }
    }

    final Map<String, dynamic> body = {
      'first_name': firstName.getOrCrash(),
      if (lastName != null && lastName.isValid()) 'last_name': lastName.getOrCrash(),
      if (gender != null && gender.isValid()) 'gender': gender.getOrCrash(),
      if (birthMonth != null) 'birth_month': birthMonth,
      if (birthDay != null) 'birth_day': birthDay,
      if (referral != null && referral.isValid() && referral.getOrCrash().isNotEmpty)
        'referral_code': referral.getOrCrash(),
      if (avatarUrl != null && avatarUrl.isValid()) 'avatar_url': avatarUrl.getOrCrash(),
      // Add email/phone here if your repo provided them in context (see earlier note)
    };

    final res = await dio.put<Map<String, dynamic>>(
      '/user/auth/profile', // baseUrl = http://localhost:8080/api/v2/
      data: body,
      options: Options(
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token', // 👈 use saved token
        },
      ),
    );

    final code = res.statusCode ?? 0;
    final payload = res.data;

    if (code == 200 && payload != null) {
      final dataJson = (payload['data'] is Map)
          ? (payload['data'] as Map).cast<String, dynamic>()
          : payload.cast<String, dynamic>();
      return mapUserProfile(dataJson); // keep as is; implement later if needed
    }

    if (payload != null && payload['error'] is String) {
      throw Exception(payload['error'] as String); // e.g., "Missing or invalid token"
    }

    throw Exception(res.statusMessage ?? 'Unexpected status: $code');
  }

  // ───────────────── Email/Password ─────────────────

  @override
  Future<AuthSession> loginWithEmailPassword({
    required EmailAddress email,
    required Password password,
  }) async {
    final token = await local.readAccessToken();
    
    final response = await dio.post<Map<String, dynamic>>(
      '/user/auth/login',
      data: {
        'email': email.getOrCrash(),
        'password': password.getOrCrash(),
      },
      options: Options(
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
          if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
        },
      ),
    );

    final code = response.statusCode ?? 0;
    final data = response.data;

    if (code == 200 && data != null && data['status'] == 'success') {
      final payload = (data['data'] is Map)
          ? (data['data'] as Map).cast<String, dynamic>()
          : data.cast<String, dynamic>();
      return mapAuthSession(payload);
    }

    if (code == 401 || code == 422) {
      final msg = (data != null && data['message'] is String)
          ? data['message'] as String
          : 'Invalid email or password';
      throw Exception(msg);
    }

    throw Exception(response.statusMessage ?? 'Unexpected status: $code');
  }

  @override
  Future<AuthSession> registerWithEmailPassword({
    required EmailAddress email,
    required Password password,
    required FirstName firstName,
    LastName? lastName,
  }) async {
    final response = await dio.post<Map<String, dynamic>>(
      '/user/auth/register',
      data: {
        'email': email.getOrCrash(),
        'password': password.getOrCrash(),
        'first_name': firstName.getOrCrash(),
        if (lastName != null && lastName.isValid()) 'last_name': lastName.getOrCrash(),
      },
      options: Options(
        method: 'POST',
        headers: {'Content-Type': 'application/json'},
      ),
    );

    final code = response.statusCode ?? 0;
    final data = response.data;

    if (code == 200 && data != null && data['status'] == 'success') {
      final payload = (data['data'] is Map)
          ? (data['data'] as Map).cast<String, dynamic>()
          : data.cast<String, dynamic>();
      return mapAuthSession(payload);
    }

    if (code == 422) {
      final msg = (data != null && data['message'] is String)
          ? data['message'] as String
          : 'Registration failed. Please check your details.';
      throw Exception(msg);
    }

    if (code == 409) {
      final msg = (data != null && data['message'] is String)
          ? data['message'] as String
          : 'Email already exists';
      throw Exception(msg);
    }

    throw Exception(response.statusMessage ?? 'Unexpected status: $code');
  }

  // ───────────────── Personalized bootstrap ─────────────────

  @override
  Future<void> personalizedBootstrap({GeoSnapshot? lastGeo}) async {
    throw UnimplementedError();
  }

  // ───────────────── Helpers ─────────────────

  Future<Map<String, dynamic>> post(
      String path, {
        Map<String, dynamic>? body,
        Map<String, dynamic>? query,
        Options? options,
      }) async {
    throw UnimplementedError();
  }

  String? extractServerMessage(DioException e) {
    throw UnimplementedError();
  }

  Map<String, dynamic> deviceJson(DeviceInfo device) {
    throw UnimplementedError();
  }

  Map<String, dynamic> contactJson(OtpContact contact) {
    throw UnimplementedError();
  }

  String contactMethodFromUnion(OtpContact contact) {
    throw UnimplementedError();
  }

  String contactValueFromUnion(OtpContact contact) {
    throw UnimplementedError();
  }

  AuthSession mapAuthSession(Map<String, dynamic> json) {
    throw UnimplementedError();
  }

  UserProfile mapUserProfile(Map<String, dynamic> json) {
    throw UnimplementedError();
  }
}