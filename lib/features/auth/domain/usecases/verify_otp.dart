// lib/features/auth/domain/usecases/verify_otp.dart
import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import '../../../../core/error/failure.dart';
import '../entities/auth_entities.dart';
import '../entities/auth_value_object.dart';
import '../repositories/i_auth_repository.dart';

class VerifyOtp {
  final AuthRepository _repo;
  VerifyOtp(this._repo);
  Future<Either<AuthFailure, AuthSession>> call({
    required OtpContact contact,
    required OtpCode code,
    required DeviceInfo device,
  }) =>
      _repo.verifyOtp(contact: contact, code: code, device: device);
}