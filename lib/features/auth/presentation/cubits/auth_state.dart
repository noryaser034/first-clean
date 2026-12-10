import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
sealed class AuthState with _$AuthState {
  const AuthState._();

  const factory AuthState.idle() = AuthIdle;
  const factory AuthState.submitting() = AuthSubmitting;
  const factory AuthState.authenticated(Session session) = AuthAuthenticated;
  const factory AuthState.registered({@Default(false) bool isRateLimited}) =
      AuthRegistered;
  const factory AuthState.failed(Failure failure) = AuthFailed;

  bool get isBusy => this is AuthSubmitting || this is AuthAuthenticated;
}
