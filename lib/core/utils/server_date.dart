import 'package:json_annotation/json_annotation.dart';

class ServerDate implements JsonConverter<DateTime, String> {
  const ServerDate();

  static const _serverZone = _EuropeanZone(winterOffset: Duration(hours: 1));
  static final _explicitZone = RegExp(
    r'(Z|[+-]\d{2}:?\d{2})$',
    caseSensitive: false,
  );

  static DateTime parse(String value) {
    final instant = _explicitZone.hasMatch(value)
        ? DateTime.parse(value)
        : _serverZone.toInstant(DateTime.parse('${_withTime(value)}Z'));
    return instant.toLocal();
  }

  static String format(DateTime date) => _serverZone
      .toWallClock(date.toUtc())
      .toIso8601String()
      .replaceFirst('Z', '');

  static String _withTime(String value) =>
      value.contains(':') ? value : '${value}T00:00:00';

  @override
  DateTime fromJson(String json) => parse(json);

  @override
  String toJson(DateTime date) => format(date);
}

class _EuropeanZone {
  const _EuropeanZone({required this.winterOffset});

  static const _summerShift = Duration(hours: 1);
  static const _switchHourUtc = 1;

  final Duration winterOffset;

  DateTime toWallClock(DateTime instant) {
    final winter = instant.add(winterOffset);
    return _isSummer(instant) ? winter.add(_summerShift) : winter;
  }

  DateTime toInstant(DateTime wallClock) {
    final winter = wallClock.subtract(winterOffset);
    final summer = winter.subtract(_summerShift);
    return _isSummer(summer) && _isSummer(winter) ? summer : winter;
  }

  bool _isSummer(DateTime instant) =>
      !instant.isBefore(_lastSunday(instant.year, DateTime.march)) &&
      instant.isBefore(_lastSunday(instant.year, DateTime.october));

  DateTime _lastSunday(int year, int month) {
    final lastDay = DateTime.utc(year, month + 1, 0, _switchHourUtc);
    return lastDay.subtract(Duration(days: lastDay.weekday % 7));
  }
}
