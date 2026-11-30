import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/features/addresses/domain/entities/address.dart';
import 'package:first_clean/features/addresses/domain/repositories/addresses_repository.dart';
import 'package:first_clean/features/addresses/domain/usecases/get_my_addresses.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_cubit.dart';
import 'package:first_clean/features/addresses/presentation/cubits/addresses_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

import 'dart:async';

class _FakeRepository extends Fake implements AddressesRepository {
  final replies = <Completer<Either<Failure, List<Address>>>>[];

  @override
  Future<Either<Failure, List<Address>>> getMyAddresses() {
    replies.add(Completer());
    return replies.last.future;
  }
}

Either<Failure, List<Address>> _addresses(List<int> ids) => Right([
  for (final id in ids)
    Address(
      addressID: id,
      phoneNumber: '01012345678',
      streetName: 'شارع',
      area: 'الدقي',
      buildingNumber: '1',
      apartmentNumber: '2',
    ),
]);

void main() {
  late _FakeRepository repository;
  late AddressesCubit cubit;

  setUp(() {
    repository = _FakeRepository();
    cubit = AddressesCubit(GetMyAddresses(repository));
  });
  tearDown(() => cubit.close());

  Future<void> run(Future<void> Function() action, List<int> ids) async {
    final done = action();
    repository.replies.last.complete(_addresses(ids));
    await done;
  }

  test('selects the first address, then keeps the choice', () async {
    await run(cubit.load, [5, 3]);
    expect(cubit.state.selectedAddressId, 5);
    cubit.select(3);
    await run(cubit.load, [5, 3]);
    expect(cubit.state.selectedAddressId, 3);
  });

  test('selects the newest address whatever the order', () async {
    await run(cubit.loadNewest, [5, 9, 3]);
    expect(cubit.state.selectedAddressId, 9);
  });

  test('has no selection without addresses', () async {
    await run(cubit.loadNewest, []);
    expect(cubit.state, const AddressesState.loaded([]));
  });

  test('ignores a reply that arrives after a reset', () async {
    final done = cubit.load();
    cubit.reset();
    repository.replies.single.complete(_addresses([5]));
    await done;
    expect(cubit.state, const AddressesState.loading());
  });
}
