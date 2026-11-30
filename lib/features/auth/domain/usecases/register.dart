import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/auth/domain/entities/registration.dart';
import 'package:first_clean/features/auth/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class Register {
  const Register(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, Unit>> call(Registration registration) =>
      _repository.register(registration);
}
