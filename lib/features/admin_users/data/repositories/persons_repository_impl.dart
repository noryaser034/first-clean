import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/features/admin_users/data/datasources/persons_remote_data_source.dart';
import 'package:first_clean/features/admin_users/domain/entities/person.dart';
import 'package:first_clean/features/admin_users/domain/repositories/persons_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: PersonsRepository)
class PersonsRepositoryImpl implements PersonsRepository {
  const PersonsRepositoryImpl(this._remote);

  final PersonsRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<Person>>> getAll() => guard(() async {
    final models = await _remote.getAll();
    return [for (final model in models) model.toEntity()];
  });

  @override
  Future<Either<Failure, Person>> getById(int personId) =>
      guard(() async => (await _remote.getById(personId)).toEntity());
}
