import 'package:first_clean/core/utils/optional_id.dart';
import 'package:first_clean/features/admin_orders/data/models/admin_order_details_model.dart';
import 'package:first_clean/features/admin_orders/data/models/admin_order_summary_model.dart';
import 'package:first_clean/features/admin_orders/presentation/admin_order_strings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Map<String, Object?> json(int? person, int? customer) => {
    'orderID': 105,
    'personID': person,
    'customerID': customer,
    'subTotal': 80,
    'discountAmount': 0,
    'totalAmount': 80,
    'statusID': 1,
    'statusName': 'جاري الاستلام',
  };

  test('reads zero as a missing id', () {
    const id = OptionalId();
    expect(id.fromJson(0), isNull);
    expect(id.fromJson(null), isNull);
    expect(id.fromJson(7), 7);
    expect(id.toJson(7), 7);
  });

  for (final (person, customer, isOnline) in [
    (0, 7, false),
    (null, 7, false),
    (null, 0, false),
    (12, 0, true),
    (12, null, true),
    (0, 0, false),
  ]) {
    test('person $person and customer $customer', () {
      final summary = AdminOrderSummaryModel.fromJson(json(person, customer))
          .toEntity();
      final details = AdminOrderDetailsModel.fromJson(json(person, customer))
          .toEntity();
      final expectedPerson = person == 0 ? null : person;
      final expectedCustomer = customer == 0 ? null : customer;
      expect(summary.isOnline, isOnline);
      expect(details.isOnline, isOnline);
      expect(summary.personID, expectedPerson);
      expect(details.personID, expectedPerson);
      expect(summary.customerID, expectedCustomer);
      expect(details.customerID, expectedCustomer);
    });
  }

  test('an order without any id shows no number', () {
    final details = AdminOrderDetailsModel.fromJson(json(0, 0)).toEntity();
    expect(
      AdminOrderStrings.offlineCustomer(details.customerID),
      'عميل أوفلاين',
    );
  });
}
