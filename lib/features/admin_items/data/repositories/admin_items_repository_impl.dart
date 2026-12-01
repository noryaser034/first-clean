import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/features/admin_items/data/datasources/admin_items_remote_data_source.dart';
import 'package:first_clean/features/admin_items/data/models/new_service_model.dart';
import 'package:first_clean/features/admin_items/data/models/service_change_model.dart';
import 'package:first_clean/features/admin_items/domain/entities/new_service.dart';
import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:first_clean/features/admin_items/domain/repositories/admin_items_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AdminItemsRepository)
class AdminItemsRepositoryImpl implements AdminItemsRepository {
  const AdminItemsRepositoryImpl(this._remote);

  final AdminItemsRemoteDataSource _remote;

  @override
  Future<Either<Failure, Unit>> createItem(String itemName) =>
      _run(() => _remote.createItem(itemName));

  @override
  Future<Either<Failure, Unit>> createService(NewService service) =>
      _run(() => _remote.createService(NewServiceModel.fromEntity(service)));

  @override
  Future<Either<Failure, Unit>> updateService(ServiceChange change) =>
      _run(() => _remote.updateService(ServiceChangeModel.fromEntity(change)));

  @override
  Future<Either<Failure, Unit>> deleteItem(int itemId) =>
      _run(() => _remote.deleteItem(itemId));

  Future<Either<Failure, Unit>> _run(Future<void> Function() request) =>
      guard(() async {
        await request();
        return unit;
      });
}
