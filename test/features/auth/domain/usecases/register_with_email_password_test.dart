import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodlify/features/auth/domain/entities/auth_entities.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import 'package:foodlify/features/auth/domain/entities/auth_value_object.dart';
import 'package:foodlify/features/auth/domain/repositories/i_auth_repository.dart';
import 'package:foodlify/features/auth/domain/usecases/register_with_email_password.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class FakeEmailAddress extends Mock implements EmailAddress {}

class FakePassword extends Fake implements Password {}

class FakeFirstName extends Fake implements FirstName {}

class FakeLastName extends Fake implements LastName {}

void main() {
  late RegisterWithEmailPassword usecase;
  late MockAuthRepository mockAuthRepository;

  setUpAll(() {
    registerFallbackValue(FakeEmailAddress());
    registerFallbackValue(FakePassword());
    registerFallbackValue(FakeFirstName());
    registerFallbackValue(FakeLastName());
  });

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    usecase = RegisterWithEmailPassword(mockAuthRepository);
  });

  group('RegisterWithEmailPassword', () {
    final tEmail = EmailAddress('newuser@example.com');
    final tPassword = Password('password123');
    final tFirstName = FirstName('Jane');
    final tLastName = LastName('Doe');
    final tAuthSession = AuthSession(
      userId: UserId('user456'),
      accessToken: JwtToken('access_token'),
      refreshToken: JwtToken('refresh_token'),
      expiry: DateTime.now().add(const Duration(hours: 1)),
      isGuest: false,
      provider: AuthProvider.otpEmail,
      profile: UserProfile(
        firstName: tFirstName,
        lastName: tLastName,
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

    test('should return AuthSession when registration is successful', () async {
      // arrange
      when(
        () => mockAuthRepository.registerWithEmailPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
        ),
      ).thenAnswer((_) async => Right(tAuthSession));

      // act
      final result = await usecase(
        email: tEmail,
        password: tPassword,
        firstName: tFirstName,
        lastName: tLastName,
      );

      // assert
      expect(result, Right(tAuthSession));
      verify(
        () => mockAuthRepository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        ),
      ).called(1);
      verifyNoMoreInteractions(mockAuthRepository);
    });

    test('should return AuthFailure when email is already in use', () async {
      // arrange
      when(
        () => mockAuthRepository.registerWithEmailPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
          firstName: any(named: 'firstName'),
          lastName: any(named: 'lastName'),
        ),
      ).thenAnswer((_) async => const Left(AuthFailure.emailAlreadyInUse()));

      // act
      final result = await usecase(
        email: tEmail,
        password: tPassword,
        firstName: tFirstName,
        lastName: tLastName,
      );

      // assert
      expect(result, const Left(AuthFailure.emailAlreadyInUse()));
      verify(
        () => mockAuthRepository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        ),
      ).called(1);
    });

    test(
      'should return AuthFailure when registration fails with network error',
      () async {
        // arrange
        when(
          () => mockAuthRepository.registerWithEmailPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
            firstName: any(named: 'firstName'),
            lastName: any(named: 'lastName'),
          ),
        ).thenAnswer((_) async => const Left(AuthFailure.networkError()));

        // act
        final result = await usecase(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        );

        // assert
        expect(result, const Left(AuthFailure.networkError()));
        verify(
          () => mockAuthRepository.registerWithEmailPassword(
            email: tEmail,
            password: tPassword,
            firstName: tFirstName,
            lastName: tLastName,
          ),
        ).called(1);
      },
    );

    test(
      'should return AuthFailure when registration fails with server error',
      () async {
        // arrange
        when(
          () => mockAuthRepository.registerWithEmailPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
            firstName: any(named: 'firstName'),
            lastName: any(named: 'lastName'),
          ),
        ).thenAnswer((_) async => const Left(AuthFailure.serverError()));

        // act
        final result = await usecase(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        );

        // assert
        expect(result, const Left(AuthFailure.serverError()));
        verify(
          () => mockAuthRepository.registerWithEmailPassword(
            email: tEmail,
            password: tPassword,
            firstName: tFirstName,
            lastName: tLastName,
          ),
        ).called(1);
      },
    );
  });
}
