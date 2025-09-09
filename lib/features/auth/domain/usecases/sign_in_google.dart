// lib/features/auth/domain/usecases/sign_in_google.dart
import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import '../entities/auth_entities.dart';
import '../entities/auth_value_object.dart';
import '../repositories/i_auth_repository.dart';


class SignInGoogle {
  final AuthRepository _repo;
  SignInGoogle(this._repo);
  Future<Either<AuthFailure, AuthSession>> call({
    required SocialIdToken idToken,
    required DeviceInfo device,
  }) =>
      _repo.signInWithGoogle(idToken: idToken, device: device);
}