import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AuthRepository {
  Future<Either<Failure, Session>> login(Credentials credentials);

  Future<Either<Failure, Unit>> register(Registration registration);

  Future<Either<Failure, Option<Session>>> restoreSession();

  Future<Either<Failure, Unit>> logout();
}
