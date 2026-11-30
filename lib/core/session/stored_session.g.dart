// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoredSession _$StoredSessionFromJson(Map<String, dynamic> json) =>
    _StoredSession(
      accessToken: json['accessToken'] as String,
      phone: json['phone'] as String,
      refreshToken: json['refreshToken'] as String?,
    );

Map<String, dynamic> _$StoredSessionToJson(_StoredSession instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'phone': instance.phone,
      'refreshToken': instance.refreshToken,
    };
