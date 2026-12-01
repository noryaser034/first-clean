import 'package:first_clean/features/admin_orders/data/models/admin_order_summary_model.dart';
import 'package:first_clean/features/admin_orders/domain/entities/admin_order_summary.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/order_source.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_cubit.dart';
import 'package:first_clean/features/admin_orders/presentation/cubits/orders_filter_state.dart';
import 'package:flutter_test/flutter_test.dart';

AdminOrderSummary _order(int id, int statusId, {int? person}) =>
    AdminOrderSummary(
      orderID: id,
      totalAmount: 10,
      statusID: statusId,
      statusName: 'x',
      personID: person,
      customerID: person == null ? 7 : null,
    );

void main() {
  final orders = [_order(104, 1, person: 12), _order(105, 1), _order(204, 2)];

  List<int> ids(OrdersFilterState filter) => [
    for (final order in filter.apply(orders)) order.orderID,
  ];

  test('filters by source and status together', () {
    expect(ids(const OrdersFilterState()), [104, 105, 204]);
    expect(ids(const OrdersFilterState(source: OrderSource.online)), [104]);
    expect(
      ids(const OrdersFilterState(source: OrderSource.offline, statusId: 2)),
      [204],
    );
  });

  test('an order with no personID is offline even when customerID is 0', () {
    final order = AdminOrderSummaryModel.fromJson({
      'orderID': 8,
      'personID': null,
      'customerID': 0,
      'totalAmount': 25,
      'statusID': 1,
      'statusName': 'جاري الاستلام',
    }).toEntity();
    expect(order.isOnline, isFalse);
    final offline = const OrdersFilterState(source: OrderSource.offline)
        .apply([order])
        .map((o) => o.orderID);
    final online = const OrdersFilterState(source: OrderSource.online)
        .apply([order]);
    expect(offline, [8]);
    expect(online, isEmpty);
  });

  test('searches by number in western and arabic digits', () {
    expect(ids(const OrdersFilterState(query: '#104')), [104]);
    expect(ids(const OrdersFilterState(query: '٠٤')), [104, 204]);
    expect(ids(const OrdersFilterState(query: ' ')), [104, 105, 204]);
    expect(ids(const OrdersFilterState(query: '999')), isEmpty);
  });

  test('the status can be cleared and closing search clears the query', () {
    final cubit = OrdersFilterCubit()
      ..selectStatus(2)
      ..selectStatus(null)
      ..toggleSearch()
      ..search('104')
      ..toggleSearch();
    expect(cubit.state, const OrdersFilterState());
    cubit.close();
  });
}
