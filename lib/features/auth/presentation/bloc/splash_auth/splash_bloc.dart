// import 'dart:async';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:injectable/injectable.dart';
//
// import '../../../../../applications/usecases/session_repository.dart';
// import '../../../../../core/config/log_repository.dart';
// import '../../../../../core/identity/device_registration_repository.dart';
// import '../../../../../core/maps/map_repository.dart';
// import '../../../../../core/messaging/messaging_repository.dart';
// import '../../../../../core/permissions/permission_repository.dart';
// import '../../../domain/repositories/i_auth_repository.dart';
// import 'splash_event.dart';
// import 'splash_state.dart';
// import 'dart:async';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:injectable/injectable.dart';
//
// import 'splash_event.dart';
// import 'splash_state.dart';
//
//
//
// @injectable
// class SplashBloc extends Bloc<SplashEvent, SplashState> {
//   final SessionRepository sessions;
//   final AuthRepository auth;
//   final DeviceRegistrationRepository devices;
//   final MessagingRepository messaging;
//   final MapRepository maps;
//   final PermissionRepository perms;
//   final LogRepository log;
//
//   SplashBloc({
//     required this.sessions,
//     required this.auth,
//     required this.devices,
//     required this.messaging,
//     required this.maps,
//     required this.perms,
//     required this.log,
//   }) : super(SplashState.initial()) {
//     // exactly like your RegisterBloc style: lambdas for simple transitions,
//     // one private method for the heavier "started" work.
//
//     on<SplashStarted>((event, emit) => _onStarted(event, emit));
//
//     on<SplashSessionResolved>((event, emit) {
//       switch (event.decision) {
//         case SplashRouteDecision.guestOk:
//           emit(state.copyWith(status: SplashStatus.bootstrappingGuest, decision: event.decision));
//           add(const SplashEvent.bootstrapGuestRequested());
//           break;
//         case SplashRouteDecision.userOk:
//           emit(state.copyWith(status: SplashStatus.bootstrappingUser, decision: event.decision));
//           add(const SplashEvent.bootstrapUserRequested());
//           break;
//         case SplashRouteDecision.loginRequired:
//           emit(state.copyWith(status: SplashStatus.routeLogin, decision: event.decision));
//           break;
//       }
//     });
//
//     on<SplashBootstrapGuestRequested>((event, emit) {
//       // TODO: guest P0 bootstrap
//       emit(state.copyWith(status: SplashStatus.routeHomeGuest));
//       add(const SplashEvent.backgroundWarmupsRequested());
//     });
//
//     on<SplashBootstrapUserRequested>((event, emit) {
//       // TODO: user P0 bootstrap
//       emit(state.copyWith(status: SplashStatus.routeHomeUser));
//       add(const SplashEvent.backgroundWarmupsRequested());
//     });
//
//     on<SplashBackgroundWarmupsRequested>((event, emit) {
//       // fire-and-forget background warmups
//       unawaited(_runP1Warmups());
//     });
//   }
//
//   // ---- private, heavier step (like your _onSubmit) ----
//   Future<void> _onStarted(SplashStarted event, Emitter<SplashState> emit) async {
//     emit(state.copyWith(status: SplashStatus.deciding));
//
//     // TODO: read session & decide (guest/user/login); for now, stub:
//     emit(state.copyWith(status: SplashStatus.routeLogin));
//   }
//
//   // ---- internals (stubs only) ----
//   Future<void> _runP1Warmups() async {
//     // TODO: maps.ensureSdkInitialized, warmRenderer, read permission states, quick coarse location...
//     return;
//   }
// }
