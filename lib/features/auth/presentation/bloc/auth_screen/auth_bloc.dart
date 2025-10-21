// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:injectable/injectable.dart';
// import 'package:dartz/dartz.dart';
//
// import '../../../../../applications/usecases/session_repository.dart';
// import '../../../../../core/config/log_repository.dart';
// import '../../../domain/entities/auth_failure.dart';
// import '../../../domain/entities/auth_value_object.dart' as e;
// import '../../../domain/repositories/i_auth_repository.dart';
// import 'auth_event.dart';
// import 'auth_state.dart';
//
//
// @injectable
// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final AuthRepository auth;
//   final SessionRepository sessions;
//   final LogRepository log;
//
//   AuthBloc(this.auth, this.sessions, this.log) : super(AuthState.initial()) {
//     // reset
//     on<AuthInit>((e, emit) => emit(AuthState.initial()));
//
//     // --- OTP ---
//     on<AuthStartOtp>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.loading, message: null));
//       final r = await auth.startOtp(contact: e.contact);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (_) => emit(state.copyWith(status: AuthStatus.codeSent)),
//       );
//     });
//
//     on<AuthResendOtp>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.loading, message: null));
//       final r = await auth.resendOtp(contact: e.contact);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (_) {
//           // optional: set a cooldown, e.g., 30s
//           emit(state.copyWith(status: AuthStatus.codeSent, resendCooldown: some(const Duration(seconds: 30))));
//         },
//       );
//     });
//
//     on<AuthVerifyOtp>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.verifying, message: null));
//       final r = await auth.verifyOtp(contact: e.contact, code: e.code);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (session) async {
//           await sessions.write(session);
//           emit(state.copyWith(status: AuthStatus.userReady, session: session));
//         },
//       );
//     });
//
//     // --- Guest ---
//     on<AuthContinueAsGuest>((e, emit) async {
//       // temporary stub until AuthRepository is wired
//       emit(state.copyWith(
//         status: AuthStatus.guestReady,
//         session: null, // or create a dummy AuthSession()
//       ));
//     });
//
//     // --- Social ---
//     on<AuthSignInWithGoogle>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.loading, message: null));
//       final r = await auth.signInWithGoogle(idToken: e.idToken);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (session) async {
//           await sessions.write(session);
//           emit(state.copyWith(status: AuthStatus.userReady, session: session));
//         },
//       );
//     });
//
//     on<AuthSignInWithApple>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.loading, message: null));
//       final r = await auth.signInWithApple(idToken: e.idToken);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (session) async {
//           await sessions.write(session);
//           emit(state.copyWith(status: AuthStatus.userReady, session: session));
//         },
//       );
//     });
//
//     // --- Session lifecycle ---
//     on<AuthRefreshToken>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.refreshing, message: null));
//       final r = await auth.refreshToken(refreshToken: e.refreshToken);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (session) async {
//           await sessions.write(session);
//           emit(state.copyWith(status: AuthStatus.userReady, session: session));
//         },
//       );
//     });
//
//     on<AuthSignOut>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.loading, message: null));
//       final r = await auth.signOut();
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (_) async {
//           await sessions.clear();
//           emit(state.copyWith(status: AuthStatus.signedOut, session: null));
//         },
//       );
//     });
//
//     // --- Profile setup ---
//     on<AuthSetupProfile>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.profileUpdating, message: null));
//       final r = await auth.setupProfile(
//         firstName: e.firstName,
//         lastName: e.lastName,
//         gender: e.gender,
//         birthday: e.birthday,
//         referral: e.referral,
//         avatarUrl: e.avatarUrl,
//       );
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (profile) => emit(state.copyWith(status: AuthStatus.userReady, profile: profile)),
//       );
//     });
//
//     // --- Personalization/bootstrap ---
//     on<AuthPersonalizedBootstrap>((e, emit) async {
//       emit(state.copyWith(status: AuthStatus.loading, message: null));
//       final r = await auth.personalizedBootstrap(lastGeo: e.lastGeo);
//       r.fold(
//             (f) => emit(state.copyWith(status: AuthStatus.failure, message: _err(f))),
//             (_) => emit(state.copyWith(status: AuthStatus.personalized)),
//       );
//     });
//   }
//
//   String _err(AuthFailure f) {
//     return f.map(
//       serverError: (_) => 'Server error occurred',
//       networkError: (_) => 'No internet connection',
//       unauthorized: (_) => 'Unauthorized',
//       tokenExpired: (_) => 'Session expired',
//       otpInvalid: (_) => 'Invalid OTP',
//       cancelledByUser: (_) => 'Request was cancelled',
//       accountNotFound: (_) => 'Account not found with provided credentials',
//       emailAlreadyInUse: (_) => 'Email already in use',
//       invalidEmailAndPasswordCombination: (_) => 'Invalid email/password combination',
//       googleSignInAborted: (_) => 'Google sign-in was aborted',
//       appleSignInAborted: (_) => 'Apple sign-in was aborted',
//       invalidIdToken: (_) => 'Invalid identity token',
//       pinSetupFailed: (_) => 'Failed to set up transaction PIN',
//       cache: (_) => 'Cache error occurred',
//       custom: (c) => c.message,
//     );
//   }
// }
