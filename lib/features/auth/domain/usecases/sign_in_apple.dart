// lib/features/auth/domain/usecases/sign_in_apple.dart
import 'package:dartz/dartz.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import '../../../../core/entities/failure.dart';
import '../entities/auth_entities.dart';
import '../entities/auth_value_object.dart';
import '../repositories/i_auth_repository.dart';

class SignInApple {
  final AuthRepository _repo;
  SignInApple(this._repo);
  Future<Either<AuthFailure, AuthSession>> call({
    required SocialIdToken idToken,
    required DeviceInfo device,
  }) =>
      _repo.signInWithApple(idToken: idToken, device: device);
}