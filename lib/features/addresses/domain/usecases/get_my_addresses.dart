import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/domain/repositories/addresses_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetMyAddresses {
  const GetMyAddresses(this._repository);

  final AddressesRepository _repository;

  Future<Either<Failure, List<Address>>> call() => _repository.getMyAddresses();
}
