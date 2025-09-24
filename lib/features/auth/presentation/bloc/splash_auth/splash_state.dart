// import 'package:freezed_annotation/freezed_annotation.dart';
// import 'splash_event.dart';
//
// part 'splash_state.freezed.dart';
//
// enum SplashStatus { initial, deciding, bootstrappingGuest, bootstrappingUser, routeLogin, routeHomeGuest, routeHomeUser, error, }
//
// @freezed
// class SplashState with _$SplashState {
//   const factory SplashState({
//     required SplashStatus status,
//     SplashRouteDecision? decision,
//     String? message,
//   }) = _SplashState;
//
//   factory SplashState.initial() => const SplashState(
//     status: SplashStatus.initial,
//     decision: null,
//     message: null,
//   );
//
//   @override
//   // TODO: implement decision
//   SplashRouteDecision? get decision => throw UnimplementedError();
//
//   @override
//   // TODO: implement message
//   String? get message => throw UnimplementedError();
//
//   @override
//   // TODO: implement status
//   SplashStatus get status => throw UnimplementedError();
//
//
// }
