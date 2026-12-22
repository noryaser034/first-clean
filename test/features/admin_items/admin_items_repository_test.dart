import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/error/failure.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/features/admin_items/data/datasources/admin_items_remote_data_source.dart';
import 'package:first_clean/features/admin_items/data/repositories/admin_items_repository_impl.dart';
import 'package:first_clean/features/admin_items/domain/entities/new_service.dart';
import 'package:first_clean/features/admin_items/domain/entities/service_change.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';

void main() {
  late AdminBackend backend;
  late AdminItemsRepositoryImpl repository;

  setUp(() {
    backend = AdminBackend();
    repository = AdminItemsRepositoryImpl(
      AdminItemsRemoteDataSource(
        DioFactory.create([])..httpClientAdapter = backend.adapter,
      ),
    );
  });

  test('sends the documented requests', () async {
    await repository.createItem('بدلة');
    await repository.createService(
      const NewService(
        itemID: 2,
        serviceName: 'تنظيف جاف',
        price: 120,
        durationDays: 3,
        isDynamicPrice: true,
      ),
    );
    await repository.updateService(
      const ServiceChange(
        itemServiceID: 15,
        price: 140.5,
        durationDays: 4,
        isDynamicPrice: true,
      ),
    );
    await repository.deleteItem(2);
    final sent = [
      for (final (method, path, body) in backend.requests) [method, path, body],
    ];
    expect(sent, [
      [
        'POST',
        Endpoints.adminCreateItem,
        {'itemName': 'بدلة'},
      ],
      [
        'POST',
        Endpoints.adminCreateService,
        {
          'itemID': 2,
          'serviceName': 'تنظيف جاف',
          'price': 120.0,
          'durationDays': 3,
          'isDynamicPrice': true,
        },
      ],
      [
        'PUT',
        Endpoints.adminUpdateService,
        {
          'itemServiceID': 15,
          'price': 140.5,
          'durationDays': 4,
          'isDynamicPrice': true,
        },
      ],
      ['PUT', Endpoints.adminDeleteItem(2), null],
    ]);
  });

  test('reads the message of a 400 result', () async {
    backend.rejecting[Endpoints.adminCreateService] = 'Price is not valid';
    final result = await repository.createService(
      const NewService(itemID: 2, serviceName: 'x', price: 1, durationDays: 1),
    );
    expect(
      result.getLeft().toNullable(),
      const Failure.api(serverMessage: 'Price is not valid', code: 'INVALID'),
    );
  });
}
