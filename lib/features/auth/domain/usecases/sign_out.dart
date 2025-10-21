// lib/features/auth/domain/usecases/sign_out.dart
import 'package:dartz/dartz.dart';
import '../entities/auth_failure.dart';
import '../repositories/i_auth_repository.dart';

class SignOut {
  final AuthRepository _repo;
  SignOut(this._repo);
  Future<Either<AuthFailure, Unit>> call() => _repo.signOut();
}
