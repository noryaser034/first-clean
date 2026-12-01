import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:first_clean/features/admin_items/domain/repositories/admin_items_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateService {
  const UpdateService(this._repository);

  final AdminItemsRepository _repository;

  Future<Either<Failure, Unit>> call(ServiceChange change) =>
      _repository.updateService(change);
}
