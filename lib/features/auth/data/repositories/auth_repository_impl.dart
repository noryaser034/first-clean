import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/core/session/token_storage.dart';
import 'package:first_clean/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:first_clean/features/auth/data/models/login_request.dart';
import 'package:first_clean/features/auth/data/models/register_request.dart';
import 'package:first_clean/features/auth/data/session_decoder.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remote, this._tokenStorage);

  final AuthRemoteDataSource _remote;
  final TokenStorage _tokenStorage;

  @override
  Future<Either<Failure, Session>> login(Credentials credentials) => guard(
    () async {
      final tokens = await _remote.login(LoginRequest.fromEntity(credentials));
      final session = SessionDecoder.decode(tokens.accessToken);
      if (session == null) throw const FormatException();
      await _tokenStorage.write(tokens.accessToken);
      return session;
    },
  );

  @override
  Future<Either<Failure, Unit>> register(Registration registration) =>
      guard(() async {
        await _remote.register(RegisterRequest.fromEntity(registration));
        return unit;
      });

  @override
  Future<Either<Failure, Option<Session>>> restoreSession() => guard(() async {
    final token = await _tokenStorage.read();
    if (token == null) return const None();
    final session = SessionDecoder.decode(token);
    if (session == null) await _tokenStorage.clear();
    return Option.fromNullable(session);
  });

  @override
  Future<Either<Failure, Unit>> logout() => guard(() async {
    await _tokenStorage.clear();
    return unit;
  });
}
