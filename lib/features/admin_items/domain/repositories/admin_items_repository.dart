import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/admin_items/domain/entities/new_service.dart';
import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AdminItemsRepository {
  Future<Either<Failure, Unit>> createItem(String itemName);

  Future<Either<Failure, Unit>> createService(NewService service);

  Future<Either<Failure, Unit>> updateService(ServiceChange change);

  Future<Either<Failure, Unit>> deleteItem(int itemId);
}
