import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class PersonsRepository {
  Future<Either<Failure, List<Person>>> getAll();

  Future<Either<Failure, Person>> getById(int personId);
}
