// lib/features/auth/domain/usecases/refresh_token.dart
import 'package:dartz/dartz.dart';
import '../entities/auth_entities.dart';
import '../entities/auth_failure.dart';
import '../entities/auth_value_object.dart';
import '../repositories/i_auth_repository.dart';

class RefreshToken {
  final AuthRepository _repo;
  RefreshToken(this._repo);
  Future<Either<AuthFailure, AuthSession>> call(JwtToken refreshToken) =>
      _repo.refreshToken(refreshToken: refreshToken);
}
