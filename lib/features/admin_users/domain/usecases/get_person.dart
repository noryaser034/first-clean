import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/domain/repositories/persons_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPerson {
  const GetPerson(this._repository);

  final PersonsRepository _repository;

  Future<Either<Failure, Person>> call(int personId) =>
      _repository.getById(personId);
}
