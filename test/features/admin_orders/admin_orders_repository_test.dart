import 'package:first_clean/core/config/endpoints.dart';
import 'package:first_clean/core/network/dio_factory.dart';
import 'package:first_clean/features/admin_orders/data/datasources/admin_orders_remote_data_source.dart';
import 'package:first_clean/features/admin_orders/data/repositories/admin_orders_repository_impl.dart';
import 'package:first_clean/features/admin_orders/domain/entities/offline_order.dart';
import 'package:first_clean/features/orders/domain/entities/new_order_item.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_backend.dart';

void main() {
  late AdminBackend backend;
  late AdminOrdersRepositoryImpl repository;

  setUp(() {
    backend = AdminBackend();
    repository = AdminOrdersRepositoryImpl(
      AdminOrdersRemoteDataSource(
        DioFactory.create([])..httpClientAdapter = backend.adapter,
      ),
    );
  });

  test('tells online from offline orders', () async {
    final orders = (await repository.getAll()).getOrElse((_) => []);
    expect(
      {for (final order in orders) order.orderID: order.isOnline},
      {101: true, 102: false, 103: true, 104: true, 105: false},
    );
  });

  test('reads details with server dates', () async {
    final details = (await repository.getDetails(105)).toNullable()!;
    expect(details.customerID, 8);
    expect(details.isOnline, isFalse);
    expect(
      details.items.first.item.expectedDeliveryDate,
      DateTime.utc(2026, 11, 30, 11).toLocal(),
    );
  });

  test('lists the available tags', () async {
    final tags = (await repository.getAvailableTags()).toNullable()!;
    expect(
      [for (final tag in tags) (tag.tagID, tag.tagCode)],
      [(1, 'A1'), (2, 'B1')],
    );
    expect(backend.requests.single.$1, 'GET');
  });

  test('creating a tag posts only its code', () async {
    await repository.createTag('C1');
    expect(backend.requests.single.$1, 'POST');
    expect(backend.sentTo(Endpoints.adminCreateTag), {'tagCode': 'C1'});
  });

  test('assigning uses PUT with the item and the tag', () async {
    await repository.assignTag(201, 2);
    expect(backend.requests.single.$1, 'PUT');
    expect(backend.sentTo(Endpoints.adminAssignTag), {
      'orderItemID': 201,
      'tagID': 2,
    });
  });

  test('a rejected tag write returns the server message', () async {
    backend.rejecting[Endpoints.adminCreateTag] = 'Tag already exists';
    final result = await repository.createTag('A1');
    expect(result.getLeft().toNullable()?.message, 'Tag already exists');
  });

  test('a failing tag list returns a failure', () async {
    backend.failing.add(Endpoints.adminAvailableTags);
    expect((await repository.getAvailableTags()).isLeft(), isTrue);
  });

  test('reads the tag of an item and treats a blank one as none', () async {
    backend.assignedTags[201] = 'A1';
    backend.assignedTags[202] = '  ';
    final items = (await repository.getDetails(104)).toNullable()!.items;
    expect(items.map((item) => item.tagCode), ['A1', isNull]);
    expect(items.map((item) => item.hasTag), [true, false]);
  });

  test('updates use PUT with the documented body', () async {
    await repository.updateStatus(104, 2);
    await repository.updateItemStatus(201, 4);
    expect(
      [for (final (method, path, _) in backend.requests) (method, path)],
      [
        ('PUT', Endpoints.adminUpdateOrderStatus),
        ('PUT', Endpoints.adminUpdateItemStatus),
      ],
    );
    expect(backend.sentTo(Endpoints.adminUpdateOrderStatus), {
      'orderID': 104,
      'statusID': 2,
    });
    expect(backend.sentTo(Endpoints.adminUpdateItemStatus), {
      'orderItemID': 201,
      'statusID': 4,
    });
  });

  test('an offline order sends empty optional fields as ""', () async {
    final result = await repository.createOffline(
      const OfflineOrder(
        fullName: 'أحمد محمد',
        phoneNumber: '',
        address: '',
        items: [NewOrderItem(itemServiceID: 10, quantity: 3)],
      ),
    );
    expect(result.toNullable(), 105);
    expect(backend.sentTo(Endpoints.adminCreateOfflineOrder), {
      'fullName': 'أحمد محمد',
      'phoneNumber': '',
      'address': '',
      'items': [
        {'itemServiceID': 10, 'quantity': 3},
      ],
    });
  });
}
