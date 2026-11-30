import 'package:first_clean/core/utils/date_formatter.dart';
import 'package:first_clean/core/utils/server_date.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  void expectInstants(Map<String, DateTime> cases) {
    for (final MapEntry(key: server, value: instant) in cases.entries) {
      expect(ServerDate.parse(server), instant.toLocal(), reason: server);
    }
  }

  test('spring switch on 28 March 2027', () {
    expectInstants({
      '2027-03-28T01:59:59': DateTime.utc(2027, 3, 28, 0, 59, 59),
      '2027-03-28T03:00:00': DateTime.utc(2027, 3, 28, 1),
      '2027-03-28T12:00:00': DateTime.utc(2027, 3, 28, 10),
    });
  });

  test('a skipped spring hour moves forward', () {
    expectInstants({
      '2027-03-28T02:00:00': DateTime.utc(2027, 3, 28, 1),
      '2027-03-28T02:30:00': DateTime.utc(2027, 3, 28, 1, 30),
    });
  });

  test('autumn switch on 31 October 2027', () {
    expectInstants({
      '2027-10-31T01:59:59': DateTime.utc(2027, 10, 30, 23, 59, 59),
      '2027-10-31T03:00:00': DateTime.utc(2027, 10, 31, 2),
    });
  });

  test('a repeated autumn hour is read as winter time', () {
    expectInstants({
      '2027-10-31T02:00:00': DateTime.utc(2027, 10, 31, 1),
      '2027-10-31T02:59:59': DateTime.utc(2027, 10, 31, 1, 59, 59),
    });
  });

  test('finds the last Sunday in other years', () {
    expectInstants({
      '2026-03-29T01:59:59': DateTime.utc(2026, 3, 29, 0, 59, 59),
      '2026-03-29T03:00:00': DateTime.utc(2026, 3, 29, 1),
      '2026-10-25T01:59:59': DateTime.utc(2026, 10, 24, 23, 59, 59),
      '2026-10-25T03:00:00': DateTime.utc(2026, 10, 25, 2),
      '2024-03-31T03:00:00': DateTime.utc(2024, 3, 31, 1),
      '2024-10-27T03:00:00': DateTime.utc(2024, 10, 27, 2),
    });
  });

  test('uses winter time around the new year and summer time in July', () {
    expectInstants({
      '2027-01-01T00:30:00': DateTime.utc(2026, 12, 31, 23, 30),
      '2027-07-01T12:00:00': DateTime.utc(2027, 7, 1, 10),
    });
  });

  test('writes the server clock on both sides of the switches', () {
    for (final (instant, server) in [
      (DateTime.utc(2027, 3, 28, 0, 59, 59), '2027-03-28T01:59:59.000'),
      (DateTime.utc(2027, 3, 28, 1), '2027-03-28T03:00:00.000'),
      (DateTime.utc(2027, 10, 31, 0, 59, 59), '2027-10-31T02:59:59.000'),
      (DateTime.utc(2027, 10, 31, 1), '2027-10-31T02:00:00.000'),
    ]) {
      expect(ServerDate.format(instant.toLocal()), server);
    }
  });

  test('a summer order just after midnight keeps the Egyptian day', () {
    for (final (server, day) in [
      ('2027-07-01T22:59:59', 'الخميس 1 يوليو'),
      ('2027-07-01T23:00:00', 'الجمعة 2 يوليو'),
    ]) {
      final egypt = ServerDate.parse(server)
          .toUtc()
          .add(const Duration(hours: 3));
      expect(DateFormatter.weekdayDayMonth(egypt), day, reason: server);
    }
  });
}
