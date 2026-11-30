import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class RestoreSession {
  const RestoreSession(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Option<Session>>> call() =>
      _repository.restoreSession();
}
