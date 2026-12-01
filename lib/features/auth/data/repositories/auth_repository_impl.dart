import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/core/session/credential_store.dart';
import 'package:first_clean/core/session/session_storage.dart';
import 'package:first_clean/core/session/stored_session.dart';
import 'package:first_clean/core/session/token_claims.dart';
import 'package:first_clean/core/utils/phone_number.dart';
import 'package:first_clean/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._storage, this._credentials);

  final AuthRemoteDataSource _remote;
  final SessionStorage _storage;
  final CredentialStore _credentials;

  @override
  Future<Either<Failure, Session>> login(Credentials credentials) async {
    final result = await guard(() async {
      final tokens = await _remote.login(credentials);
      final stored = StoredSession(
        accessToken: tokens.access,
        refreshToken: tokens.refresh,
        login: credentials.login,
        lastName: tokens.lastName,
        email: tokens.email,
      );
      final session = _toSession(stored);
      if (session == null) throw const FormatException();
      await _storage.write(stored);
      return session;
    });
    await result.match(_onLoginFailed, (_) => _saveCredentials(credentials));
    return result;
  }

  Future<void> _saveCredentials(Credentials credentials) => _credentials.save((
    login: credentials.login,
    password: credentials.password,
  ));

  Future<void> _onLoginFailed(Failure failure) async {
    if (failure is NetworkFailure || failure is TimeoutFailure) return;
    await _credentials.clear();
  }

  @override
  Future<Either<Failure, Unit>> register(Registration registration) =>
      guard(() async {
        await _remote.register(registration);
        return unit;
      });

  @override
  Future<Either<Failure, Option<Session>>> restoreSession() => guard(() async {
    final stored = await _storage.read();
    final session = stored == null || _isDead(stored)
        ? null
        : _toSession(stored);
    if (session == null) await _storage.clear();
    return Option.fromNullable(session);
  });

  @override
  Future<Either<Failure, Unit>> logout() => guard(() async {
    await _storage.clear();
    await _credentials.clear();
    return unit;
  });

  bool _isDead(StoredSession stored) =>
      PhoneNumber.toLocal(stored.login) == null ||
      stored.refreshToken == null && TokenClaims.isExpired(stored.accessToken);

  Session? _toSession(StoredSession stored) {
    final role = TokenClaims.role(stored.accessToken);
    if (role == null) return null;
    return Session(
      role: role,
      login: stored.login,
      firstName: TokenClaims.firstName(stored.accessToken),
      lastName: stored.lastName,
    );
  }
}
