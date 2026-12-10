import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/core/session/legacy_credentials.dart';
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
  const AuthRepositoryImpl(this._remote, this._storage, this._legacy);

  final AuthRemoteDataSource _remote;
  final SessionStorage _storage;
  final LegacyCredentials _legacy;

  @override
  Future<Either<Failure, Session>> login(Credentials credentials) =>
      guard(() async {
        final tokens = await _remote.login(credentials);
        final stored = StoredSession(
          accessToken: tokens.access,
          refreshToken: tokens.refresh,
          login: credentials.login,
          lastName: tokens.lastName,
        );
        final session = _toSession(stored);
        if (session == null) throw const FormatException();
        await _storage.write(stored);
        return session;
      });

  @override
  Future<Either<Failure, Unit>> register(Registration registration) =>
      guard(() async {
        await _remote.register(registration);
        return unit;
      });

  @override
  Future<Either<Failure, Option<Session>>> restoreSession() => guard(() async {
    await _legacy.purge();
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
