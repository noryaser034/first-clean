import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/addresses/domain/entities/new_address.dart';
import 'package:first_clean/features/addresses/domain/repositories/addresses_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateAddress {
  const CreateAddress(this._repository);

  final AddressesRepository _repository;

  Future<Either<Failure, Unit>> call(NewAddress address) =>
      _repository.create(address);
}
