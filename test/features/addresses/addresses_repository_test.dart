import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/features/addresses/data/datasources/addresses_remote_data_source.dart';
import 'package:first_clean/features/addresses/data/repositories/addresses_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/checkout_fixtures.dart';
import '../../support/fake_adapter.dart';

void main() {
  AddressesRepositoryImpl repository(FakeAdapter adapter) =>
      AddressesRepositoryImpl(
        AddressesRemoteDataSource(
          DioFactory.create([])..httpClientAdapter = adapter,
        ),
      );

  test('reads addresses and treats a null landmark as empty', () async {
    final adapter = FakeAdapter({
      Endpoints.myAddresses: (
        status: 200,
        body: envelope([addressJson(5), addressJson(6, landmark: 'مترو')]),
      ),
    });
    final result = await repository(adapter).getMyAddresses();
    final addresses = result.getOrElse((_) => []);
    expect(addresses.map((address) => address.addressID), [5, 6]);
    expect(addresses.map((address) => address.landmark), ['', 'مترو']);
  });

  test('sends an empty landmark as an empty string', () async {
    final adapter = FakeAdapter({
      Endpoints.createAddress: (status: 200, body: envelope(true)),
    });
    final result = await repository(adapter).create(newAddress);
    expect(result.isRight(), isTrue);
    expect(adapter.sent[Endpoints.createAddress], {
      'phoneNumber': '01012345678',
      'streetName': 'شارع التحرير',
      'area': 'الدقي',
      'buildingNumber': '12',
      'apartmentNumber': '4',
      'landmark': '',
    });
  });

  test('maps a rejected address to a failure', () async {
    final adapter = FakeAdapter({
      Endpoints.createAddress: (status: 200, body: {'isSuccess': false}),
    });
    final result = await repository(adapter).create(newAddress);
    expect(result.isLeft(), isTrue);
  });
}
