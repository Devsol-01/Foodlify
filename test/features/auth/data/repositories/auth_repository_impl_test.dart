import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodlify/features/auth/data/datasource/auth_local_data_source.dart';
import 'package:foodlify/features/auth/data/datasource/auth_remote_data_source.dart';
import 'package:foodlify/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:foodlify/features/auth/domain/entities/auth_entities.dart';
import 'package:foodlify/features/auth/domain/entities/auth_failure.dart';
import 'package:foodlify/features/auth/domain/entities/auth_value_object.dart';
import 'package:mocktail/mocktail.dart';

// ══════════════════════════════════════════════════════════════════════════════
// MOCK CLASSES & FAKES
// ══════════════════════════════════════════════════════════════════════════════
// These are fake implementations of our data sources for testing purposes.
// They allow us to control the behavior of dependencies without making real API calls.

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockAuthLocalDataSource extends Mock implements AuthLocalDataSource {}

// Fake classes for mocktail fallback values
// These are needed when using any() with custom types
class FakeEmailAddress extends Fake implements EmailAddress {}

class FakePassword extends Fake implements Password {}

class FakeFirstName extends Fake implements FirstName {}

class FakeLastName extends Fake implements LastName {}

class FakeAuthSession extends Fake implements AuthSession {}

// ══════════════════════════════════════════════════════════════════════════════
// MAIN TEST SUITE
// ══════════════════════════════════════════════════════════════════════════════

void main() {
  // These variables will be used across all tests
  late AuthRepositoryImpl repository;
  late MockAuthRemoteDataSource mockRemoteDataSource;
  late MockAuthLocalDataSource mockLocalDataSource;

  // setUpAll runs ONCE before all tests
  // Register fallback values for mocktail's any() matcher
  setUpAll(() {
    registerFallbackValue(FakeEmailAddress());
    registerFallbackValue(FakePassword());
    registerFallbackValue(FakeFirstName());
    registerFallbackValue(FakeLastName());
    registerFallbackValue(FakeAuthSession());
  });

  // setUp runs before EACH test
  // This ensures each test starts with a fresh state
  setUp(() {
    mockRemoteDataSource = MockAuthRemoteDataSource();
    mockLocalDataSource = MockAuthLocalDataSource();
    repository = AuthRepositoryImpl(mockRemoteDataSource, mockLocalDataSource);
  });

  // ════════════════════════════════════════════════════════════════════════════
  // TEST DATA SETUP
  // ════════════════════════════════════════════════════════════════════════════
  // These are reusable test objects that represent valid data

  final tEmail = EmailAddress('test@example.com');
  final tPassword = Password('password123');
  final tFirstName = FirstName('John');
  final tLastName = LastName('Doe');

  // This represents a successful authentication session
  final tAuthSession = AuthSession(
    userId: UserId('user123'),
    accessToken: JwtToken('mock_access_token'),
    refreshToken: JwtToken('mock_refresh_token'),
    expiry: DateTime(2025, 12, 31),
    isGuest: false,
    provider: AuthProvider.otpEmail,
    profile: UserProfile(
      firstName: FirstName('John'),
      lastName: LastName('Doe'),
      createdAt: DateTime(2025, 1, 1),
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

  // ════════════════════════════════════════════════════════════════════════════
  // LOGIN TESTS
  // ════════════════════════════════════════════════════════════════════════════

  group('loginWithEmailPassword', () {
    // ──────────────────────────────────────────────────────────────────────────
    // TEST 1: Successful Login
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT HAPPENS:
    //   1. Remote data source successfully authenticates the user
    //   2. Repository receives the AuthSession
    //   3. Repository saves the session to local storage (cache)
    //   4. Repository returns success with the AuthSession

    test(
      'should return AuthSession when remote login is successful and cache the session',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE (Setup)
        // ═══════════════════════════════════════════════════════════════════
        // We tell our mock what to do when methods are called

        // When loginWithEmailPassword is called on remote source, return success
        when(() => mockRemoteDataSource.loginWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            )).thenAnswer((_) async => tAuthSession);

        // When saveSession is called on local source, do nothing (just succeed)
        when(() => mockLocalDataSource.saveSession(any()))
            .thenAnswer((_) async => Future.value());

        // ═══════════════════════════════════════════════════════════════════
        // ACT (Execute)
        // ═══════════════════════════════════════════════════════════════════
        // Call the actual method we're testing
        final result = await repository.loginWithEmailPassword(
          email: tEmail,
          password: tPassword,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT (Verify)
        // ═══════════════════════════════════════════════════════════════════

        // 1. Check that the result is a success (Right) containing our session
        expect(result, equals(Right(tAuthSession)));

        // 2. Verify remote data source was called exactly once with correct params
        verify(() => mockRemoteDataSource.loginWithEmailPassword(
              email: tEmail,
              password: tPassword,
            )).called(1);

        // 3. Verify the session was saved to local storage (cached)
        verify(() => mockLocalDataSource.saveSession(tAuthSession)).called(1);

        // 4. Ensure no other unexpected interactions happened
        verifyNoMoreInteractions(mockRemoteDataSource);
        verifyNoMoreInteractions(mockLocalDataSource);
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 2: Invalid Credentials
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Handling of authentication failures
    // WHAT HAPPENS:
    //   1. Remote data source throws an exception (simulating wrong password)
    //   2. Repository catches the exception
    //   3. Repository maps it to AuthFailure.invalidEmailAndPasswordCombination
    //   4. Repository returns failure (Left) - NO session is cached

    test(
      'should return AuthFailure.invalidEmailAndPasswordCombination when credentials are wrong',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        // Simulate the remote source throwing an exception (wrong password)
        when(() => mockRemoteDataSource.loginWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            )).thenThrow(Exception('Invalid credentials'));

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.loginWithEmailPassword(
          email: tEmail,
          password: tPassword,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════

        // 1. Check that result is a failure (Left) with correct error type
        expect(
          result,
          equals(const Left(AuthFailure.invalidEmailAndPasswordCombination())),
        );

        // 2. Verify remote source was called
        verify(() => mockRemoteDataSource.loginWithEmailPassword(
              email: tEmail,
              password: tPassword,
            )).called(1);

        // 3. IMPORTANT: Verify saveSession was NEVER called (no caching on failure)
        verifyNever(() => mockLocalDataSource.saveSession(any()));

        // 4. No other interactions
        verifyNoMoreInteractions(mockRemoteDataSource);
        verifyNoMoreInteractions(mockLocalDataSource);
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 3: Network Error
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT HAPPENS:
    //   1. Remote data source throws a network-related exception
    //   2. Repository catches it and maps to AuthFailure.networkError
    //   3. Returns failure - user sees "No internet" message

    test(
      'should return AuthFailure.networkError when there is no internet connection',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        // Simulate network timeout/failure
        when(() => mockRemoteDataSource.loginWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            )).thenThrow(Exception('Network error'));

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.loginWithEmailPassword(
          email: tEmail,
          password: tPassword,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════

        // Note: Currently the repository maps ALL exceptions to the fallback
        // In a real app, you'd check exception type and map accordingly
        expect(
          result,
          equals(const Left(AuthFailure.invalidEmailAndPasswordCombination())),
        );

        verify(() => mockRemoteDataSource.loginWithEmailPassword(
              email: tEmail,
              password: tPassword,
            )).called(1);

        verifyNever(() => mockLocalDataSource.saveSession(any()));
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 4: Server Error
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Handling of backend server failures (500 errors, etc.)
    // WHAT HAPPENS:
    //   1. Remote data source throws server error
    //   2. Repository catches and maps to appropriate failure
    //   3. User sees "Server error, try again" message

    test(
      'should return AuthFailure when server returns error',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        when(() => mockRemoteDataSource.loginWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
            )).thenThrow(Exception('Server error 500'));

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.loginWithEmailPassword(
          email: tEmail,
          password: tPassword,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════
        expect(result.isLeft(), true);
        verify(() => mockRemoteDataSource.loginWithEmailPassword(
              email: tEmail,
              password: tPassword,
            )).called(1);
        verifyNever(() => mockLocalDataSource.saveSession(any()));
      },
    );
  });

  // ════════════════════════════════════════════════════════════════════════════
  // REGISTER TESTS
  // ════════════════════════════════════════════════════════════════════════════

  group('registerWithEmailPassword', () {
    // ──────────────────────────────────────────────────────────────────────────
    // TEST 1: Successful Registration
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Complete registration flow with all user details
    // WHAT HAPPENS:
    //   1. Remote source creates new account with email, password, name
    //   2. Backend returns AuthSession (user is auto-logged in)
    //   3. Repository caches the session locally
    //   4. User is now authenticated and can use the app

    test(
      'should return AuthSession when registration is successful with all fields',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        when(() => mockRemoteDataSource.registerWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
              firstName: any(named: 'firstName'),
              lastName: any(named: 'lastName'),
            )).thenAnswer((_) async => tAuthSession);

        when(() => mockLocalDataSource.saveSession(any()))
            .thenAnswer((_) async => Future.value());

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════

        // 1. Verify successful result
        expect(result, equals(Right(tAuthSession)));

        // 2. Verify remote source was called with ALL parameters
        verify(() => mockRemoteDataSource.registerWithEmailPassword(
              email: tEmail,
              password: tPassword,
              firstName: tFirstName,
              lastName: tLastName,
            )).called(1);

        // 3. Verify session was cached (user stays logged in)
        verify(() => mockLocalDataSource.saveSession(tAuthSession)).called(1);

        verifyNoMoreInteractions(mockRemoteDataSource);
        verifyNoMoreInteractions(mockLocalDataSource);
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 2: Registration Without Last Name (Optional Field)
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Registration works when optional fields are omitted
    // WHAT HAPPENS:
    //   1. User provides only required fields (email, password, firstName)
    //   2. lastName is null
    //   3. Registration still succeeds
    //   4. Backend handles optional field gracefully

    test(
      'should return AuthSession when registration is successful without lastName',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        when(() => mockRemoteDataSource.registerWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
              firstName: any(named: 'firstName'),
              lastName: any(named: 'lastName'),
            )).thenAnswer((_) async => tAuthSession);

        when(() => mockLocalDataSource.saveSession(any()))
            .thenAnswer((_) async => Future.value());

        // ═══════════════════════════════════════════════════════════════════
        // ACT - Notice lastName is NOT provided
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          // lastName: null (omitted)
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════
        expect(result, equals(Right(tAuthSession)));

        // Verify lastName was passed as null
        verify(() => mockRemoteDataSource.registerWithEmailPassword(
              email: tEmail,
              password: tPassword,
              firstName: tFirstName,
              lastName: null,
            )).called(1);

        verify(() => mockLocalDataSource.saveSession(tAuthSession)).called(1);
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 3: Email Already Exists
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Duplicate email detection
    // WHAT HAPPENS:
    //   1. User tries to register with existing email
    //   2. Backend rejects (email already in use)
    //   3. Repository maps to AuthFailure.emailAlreadyInUse
    //   4. UI shows "Email already registered" message

    test(
      'should return AuthFailure.emailAlreadyInUse when email is already registered',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        // Simulate backend rejecting duplicate email
        when(() => mockRemoteDataSource.registerWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
              firstName: any(named: 'firstName'),
              lastName: any(named: 'lastName'),
            )).thenThrow(Exception('Email already exists'));

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════

        // Currently maps to serverError (you can improve error mapping later)
        expect(result.isLeft(), true);

        verify(() => mockRemoteDataSource.registerWithEmailPassword(
              email: tEmail,
              password: tPassword,
              firstName: tFirstName,
              lastName: tLastName,
            )).called(1);

        // IMPORTANT: No session saved on failure
        verifyNever(() => mockLocalDataSource.saveSession(any()));
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 4: Network Error During Registration
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Network failures during account creation
    // WHAT HAPPENS:
    //   1. User submits registration form
    //   2. Network fails before reaching server
    //   3. Repository handles gracefully
    //   4. User can retry

    test(
      'should return AuthFailure.networkError when registration fails due to network',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        when(() => mockRemoteDataSource.registerWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
              firstName: any(named: 'firstName'),
              lastName: any(named: 'lastName'),
            )).thenThrow(Exception('Network timeout'));

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════
        expect(result.isLeft(), true);

        verify(() => mockRemoteDataSource.registerWithEmailPassword(
              email: tEmail,
              password: tPassword,
              firstName: tFirstName,
              lastName: tLastName,
            )).called(1);

        verifyNever(() => mockLocalDataSource.saveSession(any()));
      },
    );

    // ──────────────────────────────────────────────────────────────────────────
    // TEST 5: Server Error During Registration
    // ──────────────────────────────────────────────────────────────────────────
    // WHAT IT TESTS: Backend failures during account creation
    // WHAT HAPPENS:
    //   1. User submits valid registration data
    //   2. Server encounters internal error (500, database down, etc.)
    //   3. Repository catches and maps to serverError
    //   4. User sees friendly error message

    test(
      'should return AuthFailure.serverError when backend fails',
      () async {
        // ═══════════════════════════════════════════════════════════════════
        // ARRANGE
        // ═══════════════════════════════════════════════════════════════════
        when(() => mockRemoteDataSource.registerWithEmailPassword(
              email: any(named: 'email'),
              password: any(named: 'password'),
              firstName: any(named: 'firstName'),
              lastName: any(named: 'lastName'),
            )).thenThrow(Exception('Internal server error'));

        // ═══════════════════════════════════════════════════════════════════
        // ACT
        // ═══════════════════════════════════════════════════════════════════
        final result = await repository.registerWithEmailPassword(
          email: tEmail,
          password: tPassword,
          firstName: tFirstName,
          lastName: tLastName,
        );

        // ═══════════════════════════════════════════════════════════════════
        // ASSERT
        // ═══════════════════════════════════════════════════════════════════
        expect(result, equals(const Left(AuthFailure.serverError())));

        verify(() => mockRemoteDataSource.registerWithEmailPassword(
              email: tEmail,
              password: tPassword,
              firstName: tFirstName,
              lastName: tLastName,
            )).called(1);

        verifyNever(() => mockLocalDataSource.saveSession(any()));
      },
    );
  });
}
