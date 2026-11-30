import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/utils/server_date.dart';
import 'package:first_clean/features/orders/data/models/order_item_model.dart';
import 'package:flutter_test/flutter_test.dart';

String _egyptWinterDay(DateTime date) =>
    DateFormatter.weekdayDayMonth(date.toUtc().add(const Duration(hours: 2)));

void main() {
  test(
    'reads a winter date without a zone as UTC+1 and returns local time',
    () {
      final date = ServerDate.parse('2026-12-01T23:27:55.147');
      expect(date, DateTime.utc(2026, 12, 1, 22, 27, 55, 147).toLocal());
      expect(date.isUtc, isFalse);
    },
  );

  test('respects an explicit zone', () {
    final expected = DateTime.utc(2026, 12, 1, 22).toLocal();
    expect(ServerDate.parse('2026-12-01T22:00:00Z'), expected);
    expect(ServerDate.parse('2026-12-02T00:00:00+02:00'), expected);
  });

  test('keeps a date without a time on server midnight', () {
    expect(
      ServerDate.parse('2026-12-01').toUtc(),
      DateTime.utc(2026, 11, 30, 23),
    );
  });

  test('an order just after midnight in Egypt keeps the Egyptian day', () {
    for (final (server, day) in [
      ('2026-12-01T22:59:59', 'الثلاثاء 1 ديسمبر'),
      ('2026-12-01T23:00:00', 'الأربعاء 2 ديسمبر'),
      ('2026-12-01T23:27:55.147', 'الأربعاء 2 ديسمبر'),
      ('2026-12-02T00:30:00', 'الأربعاء 2 ديسمبر'),
      ('2026-12-31T23:10:00', 'الجمعة 1 يناير'),
    ]) {
      expect(_egyptWinterDay(ServerDate.parse(server)), day, reason: server);
    }
  });

  test('writes server time and reads the same instant back', () {
    final date = DateTime.utc(2026, 12, 1, 22, 30).toLocal();
    expect(ServerDate.format(date), '2026-12-01T23:30:00.000');
    expect(ServerDate.parse(ServerDate.format(date)), date);
  });

  test('order items use the server time and allow a missing date', () {
    final item = OrderItemModel.fromJson({
      'orderItemID': 5,
      'expectedDeliveryDate': '2026-12-01T23:27:55.147',
    });
    expect(_egyptWinterDay(item.expectedDeliveryDate!), 'الأربعاء 2 ديسمبر');
    expect(
      OrderItemModel.fromJson({'orderItemID': 5}).expectedDeliveryDate,
      isNull,
    );
  });
}
