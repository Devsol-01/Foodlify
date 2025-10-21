import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodlify/features/auth/domain/entities/auth_entities.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import 'package:foodlify/features/auth/domain/entities/auth_value_object.dart';
import 'package:foodlify/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:foodlify/features/auth/domain/usecases/login_with_email_password.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

// Fake classes for mocktail fallback values
class FakeEmailAddress extends Mock implements EmailAddress {}

class FakePassword extends Mock implements Password {}

void main() {
  late LoginWithEmailPassword usecase;
  late MockAuthRepository mockAuthRepository;

  // setUpAll(() {
  //   // Register fallback values for custom value objects
  //   registerFallbackValue(FakeEmailAddress());
  //   registerFallbackValue(FakePassword());
  // });

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    usecase = LoginWithEmailPassword(mockAuthRepository);
  });

  group('LoginWithEmailPassword', () {
    final tEmail = EmailAddress('test@example.com');
    final tPassword = Password('password123');
    final tAuthSession = AuthSession(
      userId: UserId('user123'),
      accessToken: JwtToken('access_token'),
      refreshToken: JwtToken('refresh_token'),
      expiry: DateTime.now().add(const Duration(hours: 1)),
      isGuest: false,
      provider: AuthProvider.otpEmail,
      profile: UserProfile(
        firstName: FirstName('John'),
        createdAt: DateTime.now(),
      ),
      device: DeviceInfo(
        deviceId: DeviceId('device123'),
        platform: DevicePlatform.android,
        appVersion: AppVersion('1.0.0'),
      ),
      permissions: const PermissionState(
        location: PermissionSetting.granted,
        notifications: PermissionSetting.granted,
        backgroundLocation: PermissionSetting.denied,
      ),
    );

    test('should return AuthSession when login is successful', () async {
      // arrange
      when(
        () => mockAuthRepository.loginWithEmailPassword(
          email: (tEmail),
          password: (tPassword),
        ),
      ).thenAnswer((_) async => Right(tAuthSession));

      // act
      final result = await usecase(email: tEmail, password: tPassword);

      // assert
      expect(result, Right(tAuthSession));
      verify(
        () => mockAuthRepository.loginWithEmailPassword(
          email: tEmail,
          password: tPassword,
        ),
      ).called(1);
      verifyNoMoreInteractions(mockAuthRepository);
    });

    test(
      'should return AuthFailure when login fails with invalid credentials',
      () async {
        // arrange
        when(
          () => mockAuthRepository.loginWithEmailPassword(
            email: (tEmail),
            password: (tPassword),
          ),
        ).thenAnswer(
          (_) async =>
              const Left(AuthFailure.invalidEmailAndPasswordCombination()),
        );

        // act
        final result = await usecase(email: tEmail, password: tPassword);

        // assert
        expect(
          result,
          const Left(AuthFailure.invalidEmailAndPasswordCombination()),
        );
        verify(
          () => mockAuthRepository.loginWithEmailPassword(
            email: tEmail,
            password: tPassword,
          ),
        ).called(1);
      },
    );

    test(
      'should return AuthFailure when login fails with network error',
      () async {
        // arrange
        when(
          () => mockAuthRepository.loginWithEmailPassword(
            email: (tEmail),
            password: (tPassword),
          ),
        ).thenAnswer((_) async => const Left(AuthFailure.networkError()));

        // act
        final result = await usecase(email: tEmail, password: tPassword);

        // assert
        expect(result, const Left(AuthFailure.networkError()));
        verify(
          () => mockAuthRepository.loginWithEmailPassword(
            email: tEmail,
            password: tPassword,
          ),
        ).called(1);
      },
    );

    test(
      'should return AuthFailure when login fails with server error',
      () async {
        // arrange
        when(
          () => mockAuthRepository.loginWithEmailPassword(
            email: (tEmail),
            password: (tPassword),
          ),
        ).thenAnswer((_) async => const Left(AuthFailure.serverError()));

        // act
        final result = await usecase(email: tEmail, password: tPassword);

        // assert
        expect(result, const Left(AuthFailure.serverError()));
        verify(
          () => mockAuthRepository.loginWithEmailPassword(
            email: tEmail,
            password: tPassword,
          ),
        ).called(1);
      },
    );
  });
}
