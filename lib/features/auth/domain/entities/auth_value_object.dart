import 'package:dartz/dartz.dart';

import '../../../../core/entities/failure.dart';
import '../../../../core/entities/value_object.dart';
import '../../../../core/entities/value_validators.dart';

class EmailAddress extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory EmailAddress(String input) =>
      EmailAddress._(validateEmailAddress(input));
  const EmailAddress._(this.value);
}

class PhoneNumber extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory PhoneNumber(String input) =>
      PhoneNumber._(validateMobileNumber(input));
  const PhoneNumber._(this.value);
}
/// Password with minimum 6 characters
class Password extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory Password(String input) => Password._(validatePassword(input));
  const Password._(this.value);
}

/// 6-digit OTP code
class OtpCode extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory OtpCode(String input) => OtpCode._(
    validateRegex(input, r'^\d{6}$', message: 'OTP must be 6 digits'),
  );
  const OtpCode._(this.value);
}

// ──────────────────────────────────────────────────────────────
// OTP Contact
// ──────────────────────────────────────────────────────────────

enum OtpMethod { email, phone }

abstract class OtpContact extends ValueObject<String> {
  final OtpMethod method;
  const OtpContact(this.method);

  /// "email" | "phone"
  String get methodString => method.name;

  /// { "contact": "<email-or-phone>", "method": "email|phone" }
  Map<String, dynamic> toJson() => {
    'contact': getOrCrash(),
    'method': methodString,
  };

  /// Convenience factories
  factory OtpContact.fromEmail(EmailAddress email) => OtpEmailContact(email);
  factory OtpContact.fromPhone(PhoneNumber phone) => OtpPhoneContact(phone);

  /// Union-like helper
  T when<T>({
    required T Function(PhoneNumber phone) phone,
    required T Function(EmailAddress email) email,
  }) {
    if (this is OtpPhoneContact) {
      return phone((this as OtpPhoneContact).phone);
    }
    return email((this as OtpEmailContact).email);
  }
}

class OtpPhoneContact extends OtpContact {
  final PhoneNumber phone;
  OtpPhoneContact(this.phone) : super(OtpMethod.phone);

  @override
  Either<ValueFailure<String>, String> get value => phone.value;
}

class OtpEmailContact extends OtpContact {
  final EmailAddress email;
  OtpEmailContact(this.email) : super(OtpMethod.email);

  @override
  Either<ValueFailure<String>, String> get value => email.value;
}

/// -------------------------
/// Tokens & IDs
/// -------------------------
class JwtToken extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory JwtToken(String input) =>
      JwtToken._(validateRequiredString(input, message: 'Token required'));
  const JwtToken._(this.value);
}

/// Google/Apple OpenID ID token (raw JWT string from provider)
class SocialIdToken extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory SocialIdToken(String input) => SocialIdToken._(
    validateRequiredString(input, message: 'ID token required'),
  );
  const SocialIdToken._(this.value);
}

class UserId extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory UserId(String input) =>
      UserId._(validateRequiredString(input, message: 'UserId required'));
  const UserId._(this.value);
}

class DeviceId extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory DeviceId(String input) =>
      DeviceId._(validateRequiredString(input, message: 'DeviceId required'));
  const DeviceId._(this.value);
}

class PushToken extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory PushToken(String input) => PushToken._(
    validateRequiredString(input, message: 'Push token required'),
  );
  const PushToken._(this.value);
}

class AppVersion extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory AppVersion(String input) => AppVersion._(
    validateRequiredString(input, message: 'App version required'),
  );
  const AppVersion._(this.value);
}

/// -------------------------
/// Names & URLs
/// -------------------------
class FirstName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory FirstName(String input) => FirstName._(
    validateMaxStringLength(
      input.trim(),
      50,
    ).flatMap((s) => validateRequiredString(s, message: 'First name required')),
  );
  const FirstName._(this.value);
}

class LastName extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory LastName(String input) =>
      LastName._(validateMaxStringLength(input.trim(), 50));
  const LastName._(this.value);
}

class UrlString extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;
  factory UrlString(String input) => UrlString._(
    validateRegex(input, r'^(https?:\/\/)[^\s]+$', message: 'Invalid URL'),
  );
  const UrlString._(this.value);
}

class Gender extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  static const allowed = ['male', 'female', 'other', 'prefer_not_to_say'];

  factory Gender(String input) {
    final normalized = input.toLowerCase();
    if (!allowed.contains(normalized)) {
      return Gender._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Invalid gender option',
          ),
        ),
      );
    }
    return Gender._(right(normalized));
  }

  const Gender._(this.value);
}

/// Birthday (MM/DD format only, year optional for privacy)
class Birthday extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory Birthday(String input) {
    final regex = RegExp(r'^(0[1-9]|1[0-2])/(0[1-9]|[12]\d|3[01])$'); // MM/DD
    if (!regex.hasMatch(input)) {
      return Birthday._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Birthday must be in MM/DD format',
          ),
        ),
      );
    }
    return Birthday._(right(input));
  }

  const Birthday._(this.value);
}

/// Referral code (optional, alphanumeric, <=10 chars)
class ReferralCode extends ValueObject<String> {
  @override
  final Either<ValueFailure<String>, String> value;

  factory ReferralCode(String input) {
    if (input.trim().isEmpty) {
      return ReferralCode._(right('')); // treat as optional empty
    }
    if (input.length > 10) {
      return ReferralCode._(
        left(ValueFailure.exceedingLength(failedValue: input, max: 10)),
      );
    }
    final regex = RegExp(r'^[A-Za-z0-9]+$');
    if (!regex.hasMatch(input)) {
      return ReferralCode._(
        left(
          ValueFailure.custom(
            failedValue: input,
            message: 'Referral code must be alphanumeric',
          ),
        ),
      );
    }
    return ReferralCode._(right(input));
  }

  const ReferralCode._(this.value);
}
