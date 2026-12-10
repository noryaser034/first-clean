import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:first_clean/features/auth/domain/usecases/login.dart';
import 'package:first_clean/features/auth/domain/usecases/register.dart';
import 'package:first_clean/features/auth/presentation/cubits/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._login, this._register) : super(const AuthState.idle());

  final Login _login;
  final Register _register;

  Future<void> login(Credentials credentials) async {
    if (state.isBusy) return;
    emit(const AuthState.submitting());
    final result = await _login(credentials);
    _finish(result.match(AuthState.failed, AuthState.authenticated));
  }

  Future<void> register(Registration registration) async {
    if (state.isBusy) return;
    emit(const AuthState.submitting());
    final result = await _register(registration);
    _finish(
      await result.match(
        (failure) async => AuthState.failed(failure),
        (_) => _signInNewAccount(registration),
      ),
    );
  }

  Future<AuthState> _signInNewAccount(Registration registration) async {
    final result = await _login(registration.credentials);
    return result.match(
      (failure) => AuthState.registered(
        isRateLimited: failure is TooManyRequestsFailure,
      ),
      AuthState.authenticated,
    );
  }

  void _finish(AuthState next) {
    if (!isClosed) emit(next);
  }
}
