import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_entities.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import 'package:foodlify/features/auth/domain/entities/auth_value_object.dart';
import 'package:foodlify/features/auth/domain/repositories/i_auth_repository.dart';

class LoginWithEmailPassword {
  final AuthRepository _repo;

  LoginWithEmailPassword(this._repo);

  Future<Either<AuthFailure, AuthSession>> call({
    required EmailAddress email,
    required Password password,
  }) => _repo.loginWithEmailPassword(email: email, password: password);
}
