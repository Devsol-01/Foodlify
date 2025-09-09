import '../../../locations/domain/entities/map_value_objects.dart';
import 'auth_value_object.dart';

/// ---- Enums ----
enum AuthProvider { otpPhone, otpEmail, google, apple, guest }
enum DevicePlatform { android, ios, web, desktop }
enum PermissionSetting { granted, denied, limited, notDetermined }

/// ---- Entities (plain Dart, immutable-by-convention) ----

class DeviceInfo {
  final DeviceId deviceId;
  final DevicePlatform platform;
  final PushToken? pushToken;
  final AppVersion appVersion;

  const DeviceInfo({
    required this.deviceId,
    required this.platform,
    this.pushToken,
    required this.appVersion,
  });

  DeviceInfo copyWith({
    DeviceId? deviceId,
    DevicePlatform? platform,
    PushToken? pushToken,
    AppVersion? appVersion,
  }) {
    return DeviceInfo(
      deviceId: deviceId ?? this.deviceId,
      platform: platform ?? this.platform,
      pushToken: pushToken ?? this.pushToken,
      appVersion: appVersion ?? this.appVersion,
    );
  }
}

class PermissionState {
  final PermissionSetting location;
  final PermissionSetting notifications;
  final PermissionSetting backgroundLocation;

  const PermissionState({
    required this.location,
    required this.notifications,
    required this.backgroundLocation,
  });

  PermissionState copyWith({
    PermissionSetting? location,
    PermissionSetting? notifications,
    PermissionSetting? backgroundLocation,
  }) {
    return PermissionState(
      location: location ?? this.location,
      notifications: notifications ?? this.notifications,
      backgroundLocation: backgroundLocation ?? this.backgroundLocation,
    );
  }
}

class GeoSnapshot {
  final GeoPointVO point;
  /// Accuracy in meters (nullable).
  final double? accuracyMeters;
  final DateTime timestamp;

  const GeoSnapshot({
    required this.point,
    this.accuracyMeters,
    required this.timestamp,
  });

  GeoSnapshot copyWith({
    GeoPointVO? point,
    double? accuracyMeters,
    DateTime? timestamp,
  }) {
    return GeoSnapshot(
      point: point ?? this.point,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

class UserProfile {
  final FirstName firstName;
  final LastName? lastName;
  final UrlString? avatarUrl;
  final DateTime createdAt;

  /// Optional enrichment
  final Gender? gender;           // normalized: male/female/non_binary/unspecified
  final Birthday? birthday;   // "MM/DD" or empty
  final ReferralCode? referral;   // A-Z0-9 (<=16) or empty

  /// Linked-provider flags
  final bool hasGoogle;
  final bool hasApple;
  final bool hasOtp;

  const UserProfile({
    required this.firstName,
    this.lastName,
    this.avatarUrl,
    required this.createdAt,
    this.gender,
    this.birthday,
    this.referral,
    this.hasGoogle = false,
    this.hasApple = false,
    this.hasOtp = false,
  });

  UserProfile copyWith({
    FirstName? firstName,
    LastName? lastName,
    UrlString? avatarUrl,
    DateTime? createdAt,
    Gender? gender,
    Birthday? birthday,
    ReferralCode? referral,
    bool? hasGoogle,
    bool? hasApple,
    bool? hasOtp,
  }) {
    return UserProfile(
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      createdAt: createdAt ?? this.createdAt,
      gender: gender ?? this.gender,
      birthday: birthday ?? this.birthday,
      referral: referral ?? this.referral,
      hasGoogle: hasGoogle ?? this.hasGoogle,
      hasApple: hasApple ?? this.hasApple,
      hasOtp: hasOtp ?? this.hasOtp,
    );
  }
}

class LinkedAccounts {
  final bool hasGoogle;
  final bool hasApple;
  final bool hasOtp;

  const LinkedAccounts({
    this.hasGoogle = false,
    this.hasApple = false,
    this.hasOtp = false,
  });

  LinkedAccounts copyWith({
    bool? hasGoogle,
    bool? hasApple,
    bool? hasOtp,
  }) {
    return LinkedAccounts(
      hasGoogle: hasGoogle ?? this.hasGoogle,
      hasApple: hasApple ?? this.hasApple,
      hasOtp: hasOtp ?? this.hasOtp,
    );
  }
}

class AuthSession {
  final UserId userId;
  final JwtToken accessToken;
  final JwtToken refreshToken;
  final DateTime expiry;
  final bool isGuest;

  /// Which path authenticated this session
  final AuthProvider provider;

  /// OTP context (if applicable)
  final OtpContact? otpContact;
  final OtpCode? otpCode;

  /// Profile snapshot (min data needed by UI)
  final UserProfile profile;

  /// Device snapshot (for backend association)
  final DeviceInfo device;

  /// Last known location for personalization
  final GeoSnapshot? lastGeo;

  /// Current runtime permissions
  final PermissionState permissions;

  const AuthSession({
    required this.userId,
    required this.accessToken,
    required this.refreshToken,
    required this.expiry,
    required this.isGuest,
    required this.provider,
    this.otpContact,
    this.otpCode,
    required this.profile,
    required this.device,
    this.lastGeo,
    required this.permissions,
  });

  bool get isExpired => DateTime.now().isAfter(expiry);

  AuthSession copyWith({
    UserId? userId,
    JwtToken? accessToken,
    JwtToken? refreshToken,
    DateTime? expiry,
    bool? isGuest,
    AuthProvider? provider,
    OtpContact? otpContact,
    OtpCode? otpCode,
    UserProfile? profile,
    DeviceInfo? device,
    GeoSnapshot? lastGeo,
    PermissionState? permissions,
  }) {
    return AuthSession(
      userId: userId ?? this.userId,
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      expiry: expiry ?? this.expiry,
      isGuest: isGuest ?? this.isGuest,
      provider: provider ?? this.provider,
      otpContact: otpContact ?? this.otpContact,
      otpCode: otpCode ?? this.otpCode,
      profile: profile ?? this.profile,
      device: device ?? this.device,
      lastGeo: lastGeo ?? this.lastGeo,
      permissions: permissions ?? this.permissions,
    );
  }
}