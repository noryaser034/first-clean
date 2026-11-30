import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/credentials.dart';
import 'package:first_clean/features/auth/domain/entities/session.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class Login {
  const Login(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Session>> call(Credentials credentials) =>
      _repository.login(credentials);
}
