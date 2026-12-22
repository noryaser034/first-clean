import 'package:first_clean/core/di/injection.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_items_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_items_state.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/offline_order_cubit.dart';
import 'package:first_clean/features/catalog/domain/entities/item.dart';
import 'package:first_clean/features/catalog/domain/entities/item_service.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/admin_driver.dart';
import '../../support/catalog_fixtures.dart';

Map<String, Object> _item(int id, String name, List<Object> services) => {
  'itemID': id,
  'itemName': name,
  'services': services,
};

Map<String, Object> _service(int id, {required bool isDynamic}) => {
  'itemServiceID': id,
  'serviceName': 'تنظيف',
  'price': 40,
  'durationDays': 3,
  'isDynamicPrice': isDynamic,
};

void main() {
  setUp(configureAdmin);
  tearDown(getIt.reset);

  test('lists every item from the api with its orderable services', () async {
    useCatalog(
      body: {
        'isSuccess': true,
        'data': [
          _item(1, 'سجاد', [_service(1, isDynamic: true)]),
          _item(2, 'قميص', [_service(0, isDynamic: false)]),
          _item(3, 'شال', const []),
          _item(4, 'فستان', [
            _service(2, isDynamic: false),
            _service(3, isDynamic: true),
          ]),
        ],
      },
    );
    final cubit = getIt<OfflineItemsCubit>();
    await cubit.load();
    final items = (cubit.state as OfflineItemsLoaded).items;
    expect(items.map((item) => item.itemName), ['سجاد', 'فستان']);
    expect(items.first.services.single.isDynamicPrice, isTrue);
    expect(items.last.services, hasLength(2));
    await cubit.close();
  });

  test('fails and then loads on retry', () async {
    useCatalog(status: 500, body: {'message': 'boom'});
    final cubit = getIt<OfflineItemsCubit>();
    await cubit.load();
    expect(cubit.state, isA<OfflineItemsFailed>());
    useCatalog();
    await cubit.load();
    expect(cubit.state, isA<OfflineItemsLoaded>());
    await cubit.close();
  });

  group('quantity', () {
    const item = Item(
      itemID: 1,
      itemName: 'سجاد',
      services: [
        ItemService(
          itemServiceID: 4,
          serviceName: 'تنظيف',
          price: 40,
          durationDays: 3,
          isDynamicPrice: true,
        ),
      ],
    );

    OfflineOrderCubit withLine() =>
        getIt<OfflineOrderCubit>()..add(item, item.services.single);

    test('grows by one and recomputes the estimate', () {
      final cubit = withLine()..changeQuantity(4, 3);
      expect(cubit.state.lines.single.quantity, 3);
      expect(cubit.state.estimate, 120);
    });

    test('removes the line when it drops below one', () {
      final cubit = withLine()
        ..changeQuantity(4, 2)
        ..changeQuantity(4, 1);
      expect(cubit.state.lines.single.quantity, 1);
      cubit.changeQuantity(4, 0);
      expect(cubit.state.lines, isEmpty);
    });

    test('ignores a line that is not there', () {
      final cubit = withLine()..changeQuantity(9, 5);
      expect(cubit.state.lines.single.quantity, 1);
    });
  });
}
