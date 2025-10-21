import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_entities.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import 'package:foodlify/features/auth/domain/entities/auth_value_object.dart';
import 'package:foodlify/features/auth/domain/repositories/i_auth_repository.dart';

class RegisterWithEmailPassword {
  final AuthRepository _repo;

  RegisterWithEmailPassword(this._repo);

  Future<Either<AuthFailure, AuthSession>> call({
    required EmailAddress email,
    required Password password,
    required FirstName firstName,
    required LastName lastName,
  }) => _repo.registerWithEmailPassword(
    email: email,
    password: password,
    firstName: firstName,
    lastName: lastName,
  );
}
