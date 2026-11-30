import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class AddressesRepository {
  Future<Either<Failure, List<Address>>> getMyAddresses();

  Future<Either<Failure, Unit>> create(NewAddress address);
}
