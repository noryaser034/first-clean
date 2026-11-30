import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/error/guard.dart';
import 'package:first_clean/features/addresses/data/datasources/addresses_remote_data_source.dart';
import 'package:first_clean/features/addresses/data/models/new_address_model.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:first_clean/features/addresses/domain/repositories/addresses_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AddressesRepository)
class AddressesRepositoryImpl implements AddressesRepository {
  const AddressesRepositoryImpl(this._remote);

  final AddressesRemoteDataSource _remote;

  @override
  Future<Either<Failure, List<Address>>> getMyAddresses() => guard(() async {
    final models = await _remote.getMyAddresses();
    return [for (final model in models) model.toEntity()];
  });

  @override
  Future<Either<Failure, Unit>> create(NewAddress address) => guard(() async {
    await _remote.create(NewAddressModel.fromEntity(address));
    return unit;
  });
}
