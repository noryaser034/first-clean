import 'package:json_annotation/json_annotation.dart';

class ServerDate implements JsonConverter<DateTime, String> {
  const ServerDate();

  static const _utcOffset = Duration(hours: 1);
  static final _zone = RegExp(r'(Z|[+-]\d{2}:?\d{2})$', caseSensitive: false);

  static DateTime parse(String value) {
    final instant = _zone.hasMatch(value)
        ? DateTime.parse(value)
        : DateTime.parse('${_withTime(value)}Z').subtract(_utcOffset);
    return instant.toLocal();
  }

  static String _withTime(String value) =>
      value.contains(':') ? value : '${value}T00:00:00';

  static String format(DateTime date) =>
      date.toUtc().add(_utcOffset).toIso8601String().replaceFirst('Z', '');

  @override
  DateTime fromJson(String json) => parse(json);

  @override
  String toJson(DateTime date) => format(date);
}
