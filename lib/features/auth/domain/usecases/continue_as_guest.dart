// lib/features/auth/domain/usecases/continue_as_guest.dart
import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import '../entities/auth_entities.dart';
import '../repositories/i_auth_repository.dart';

class ContinueAsGuest {
  final AuthRepository _repo;
  ContinueAsGuest(this._repo);
  Future<Either<AuthFailure, AuthSession>> call({required DeviceInfo device}) =>
      _repo.continueAsGuest(device: device);
}
