// lib/features/auth/domain/usecases/start_otp.dart
import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import '../entities/auth_value_object.dart';
import '../repositories/i_auth_repository.dart';

class StartOtp {
  final AuthRepository _repo;
  StartOtp(this._repo);
  Future<Either<AuthFailure, Unit>> call(OtpContact contact) =>
      _repo.startOtp(contact: contact);
}
